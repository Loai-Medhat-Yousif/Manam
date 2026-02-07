import 'package:equatable/equatable.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:manam/Repository/Models/dreams_model.dart';
import 'package:manam/Repository/Models/user_data_model.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:uuid/uuid.dart';

part 'home_state.dart';

class HomeCubit extends HydratedCubit<HomeState> {
  final SupabaseClient supabase;
  final stt.SpeechToText _speech = stt.SpeechToText();
  HomeCubit(this.supabase) : super(HomeState(selectedDate: DateTime.now()));

  //? Loads the home screen

  Future<void> loadHome() async {
    var connectivityResult = await Connectivity().checkConnectivity();
    bool isOnline = !connectivityResult.contains(ConnectivityResult.none);
    emit(state.copyWith(loading: true));

    try {
      if (isOnline) {
        await _fetchAndReplaceUser();
        await _fetchAndMergeDreams();
        await _syncDreams();
      }
    } catch (e) {
      isOnline = false;
    }

    emit(state.copyWith(loading: false));
  }

  //? Fetches the user data from the database

  Future<void> _fetchAndReplaceUser() async {
    final authUser = supabase.auth.currentUser!;
    final profile = await supabase
        .from('profiles')
        .select()
        .eq('id', authUser.id)
        .single();

    emit(
      state.copyWith(
        user: UserProfile(
          id: authUser.id,
          email: authUser.email!,
          username: profile['username'],
          imageUrl: profile['image_url'],
        ),
      ),
    );
  }

  void dailySelectedTimeReset() {
    emit(state.copyWith(selectedDate: DateTime.now()));
  }

  void setSelectedDate(DateTime date) {
    emit(state.copyWith(selectedDate: date));
  }

  //? Fetches the dreams from the database and merge them with the local data

  Future<void> _fetchAndMergeDreams() async {
    final response = await supabase
        .from('dreams')
        .select()
        .eq('user_id', state.user!.id);

    final serverDreams = response
        .map(
          (json) => Dream(
            id: json['id'],
            userId: json['user_id'],
            date: DateTime.parse(json['date']),
            content: json['content'],
            synced: true,
          ),
        )
        .toList();
    final localIds = state.dreams.map((dreams) => dreams.id).toSet();
    final newDreams = serverDreams
        .where((d) => !localIds.contains(d.id))
        .toList();

    emit(state.copyWith(dreams: [...state.dreams, ...newDreams]));
  }

  //? Sync the user data from the database with the local data

  Future<void> _syncDreams() async {
    final unsynced = state.dreams.where((d) => !d.synced).toList();
    final modified = state.modifiedDreams;
    final deleted = state.deletedDreamIds;

    for (final dream in unsynced) {
      await uploadDreamOnline(dream);
    }
    for (final dream in modified) {
      await _updateDreamOnline(dream);
    }
    for (final id in deleted) {
      await supabase.from('dreams').delete().eq('id', id);
    }

    emit(state.copyWith(modifiedDreams: [], deletedDreamIds: []));
  }

  //? Updates the dream content on the database

  Future<void> _updateDreamOnline(Dream dream) async {
    await supabase
        .from('dreams')
        .update({
          'date': dream.date.toIso8601String(),
          'content': dream.content,
        })
        .eq('id', dream.id);

    emit(
      state.copyWith(
        modifiedDreams: state.modifiedDreams
            .where((d) => d.id != dream.id)
            .toList(),
      ),
    );
  }

  //? Uploads the dream to the database

  Future<void> uploadDreamOnline(Dream dream) async {
    await supabase.from('dreams').insert({
      'id': dream.id,
      'user_id': dream.userId,
      'date': dream.date.toIso8601String(),
      'content': dream.content,
    });

    emit(
      state.copyWith(
        dreams: state.dreams
            .map((d) => d.id == dream.id ? d.copyWith(synced: true) : d)
            .toList(),
      ),
    );
  }

  //? Adds a new dream

  Future<void> addDream({
    required DateTime date,
    required String content,
  }) async {
    var connectivityResult = await Connectivity().checkConnectivity();
    final bool isOnline = !connectivityResult.contains(ConnectivityResult.none);
    final dream = Dream(
      id: const Uuid().v4(),
      userId: state.user!.id,
      date: date,
      content: content,
    );

    emit(state.copyWith(dreams: [...state.dreams, dream]));

    if (isOnline) {
      await uploadDreamOnline(dream);
    }
  }

  //? Edits a dream

  Future<void> editDream(Dream dream) async {
    final newDreams = state.dreams.map((d) {
      return d.id == dream.id ? dream : d;
    }).toList();

    emit(
      state.copyWith(
        dreams: newDreams,
        modifiedDreams: [...state.modifiedDreams, dream],
      ),
    );

    var connectivityResult = await Connectivity().checkConnectivity();
    final bool isOnline = !connectivityResult.contains(ConnectivityResult.none);

    if (isOnline) {
      await _updateDreamOnline(dream);
    }
  }

  //? Deletes a dream

  Future<void> deleteDream(Dream dream) async {
    final newDreams = state.dreams.where((d) => d.id != dream.id).toList();
    emit(
      state.copyWith(
        dreams: newDreams,
        deletedDreamIds: [...state.deletedDreamIds, dream.id],
      ),
    );

    var connectivityResult = await Connectivity().checkConnectivity();
    final bool isOnline = !connectivityResult.contains(ConnectivityResult.none);

    if (isOnline) {
      await supabase.from('dreams').delete().eq('id', dream.id);
      emit(
        state.copyWith(
          deletedDreamIds: state.deletedDreamIds
              .where((id) => id != dream.id)
              .toList(),
        ),
      );
    }
  }

  //** Speech functions **

  //? Initializes the speech recognizer

  Future<void> initializeSpeech() async {
    try {
      var status = await Permission.microphone.status;
      if (status.isGranted) {
        final available = await _initializeSpeechService();
        emit(state.copyWith(speechAvailable: available));
        return;
      }
      if (status.isDenied || status.isPermanentlyDenied) {
        emit(state.copyWith(isRequestingPermission: true));
        status = await Permission.microphone.request();
        emit(state.copyWith(isRequestingPermission: false));

        if (status.isGranted) {
          final available = await _initializeSpeechService();
          emit(state.copyWith(speechAvailable: available));
        } else {
          emit(state.copyWith(speechAvailable: false));
        }
      } else {
        emit(state.copyWith(speechAvailable: false));
      }
    } catch (e) {
      emit(state.copyWith(speechAvailable: false));
    }
  }

  Future<bool> _initializeSpeechService() async {
    try {
      final available = await _speech.initialize(
        onStatus: (status) {
          Future.delayed(Duration.zero, () {
            emit(state.copyWith(speechStatus: status));
          });
        },
        onError: (error) {
          Future.delayed(Duration.zero, () {
            emit(state.copyWith(isListening: false));
          });
        },
      );
      return available;
    } catch (e) {
      return false;
    }
  }

  //? Starts listening

  Future<void> startListening(
    Function(String) onResult,
    dreamController,
  ) async {
    if (!state.speechAvailable) {
      await initializeSpeech();
    }

    if (state.speechAvailable && !state.isListening) {
      emit(state.copyWith(isListening: true));
      final currentText = dreamController.text;

      await _speech.listen(
        onResult: (result) {
          final newText = currentText.isEmpty
              ? result.recognizedWords
              : '$currentText ${result.recognizedWords}';
          dreamController.text = newText;
          onResult(newText);
          emit(state.copyWith(lastWords: result.recognizedWords));
        },
        listenFor: const Duration(minutes: 5),
        pauseFor: const Duration(seconds: 3),
      );
    }
  }

  //? Stops listening

  Future<void> stopListening() async {
    if (state.isListening) {
      await _speech.stop();
      emit(state.copyWith(isListening: false));
    }
  }

  //** Cubit functions **

  @override
  HomeState? fromJson(Map<String, dynamic> json) {
    try {
      return HomeState.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(HomeState state) {
    return state.toJson();
  }
}
