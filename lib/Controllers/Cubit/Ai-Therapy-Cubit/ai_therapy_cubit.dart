import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:manam/Repository/Models/dreams_chat_model.dart';
import 'package:manam/Repository/Services/Ai-Therapy-Service/ai_therapy_service.dart';
import 'package:uuid/uuid.dart';

part 'ai_therapy_state.dart';

class TherapistCubit extends Cubit<TherapistState> {
  TherapistCubit(this._service) : super(TherapistState.initial());

  final TherapistService _service;

  static const int pageSize = 20;

  Future<void> loadHistory({int offset = 0}) async {
    if (!state.hasMore) return;
    if (!isClosed && !state.loading) {
      emit(state.copyWith(loading: true));
      try {
        final chats = await _service.fetchChats(
          limit: pageSize,
          offset: offset,
        );
        if (!isClosed) {
          emit(
            state.copyWith(
              messages: [...chats, ...state.messages],
              loading: false,
              hasMore: chats.length == pageSize,
            ),
          );
        }
      } catch (e) {
        if (!isClosed) {
          emit(
            state.copyWith(error: "Auth_Error_Connection".tr(), loading: false),
          );
        }
      }
    }
  }

  Future<void> sendMessage(String text) async {
    final userMsg = ChatMessage(
      id: const Uuid().v4(),
      role: 'user',
      message: text,
      createdAt: DateTime.now(),
    );

    try {
      if (!isClosed) emit(state.copyWith(aiThinking: true));
      await _service.saveMessage(userMsg);
      if (!isClosed) {
        emit(state.copyWith(messages: [userMsg, ...state.messages]));
      }
      final aiReply = await _service.askTherapist(state.messages);
      if (!isClosed) {
        emit(
          state.copyWith(
            messages: [aiReply, ...state.messages],
            aiThinking: false,
          ),
        );
      }

      await _service.saveMessage(aiReply);
    } catch (e) {
      if (!isClosed) {
        emit(
          state.copyWith(
            error: "Auth_Error_Connection".tr(),
            aiThinking: false,
          ),
        );
      }
    }
  }

  Future<void> deleteMessage(String messageId) async {
    try {
      await _service.deleteMessage(messageId);
      final updatedMessages = state.messages
          .where((m) => m.id != messageId)
          .toList();

      if (!isClosed) emit(state.copyWith(messages: updatedMessages));
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(error: "Auth_Error_Connection".tr()));
      }
    }
  }

  Future<void> clearConversation() async {
    try {
      await _service.deleteAllMessages();
      if (!isClosed) emit(state.copyWith(messages: []));
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(error: "Auth_Error_Connection".tr()));
      }
    }
  }
}
