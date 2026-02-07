part of 'home_cubit.dart';

class HomeState extends Equatable {
  final UserProfile? user;
  final List<Dream> dreams;
  final bool loading;
  final DateTime selectedDate;
  final DateTime? addDate;
  final bool isListening;
  final bool speechAvailable;
  final String? lastWords;
  final String? speechStatus;
  final String? speechError;
  final List<String> deletedDreamIds;
  final List<Dream> modifiedDreams;
  final bool isRequestingPermission;

  const HomeState({
    this.user,
    this.dreams = const [],
    this.loading = false,
    required this.selectedDate,
    this.addDate,
    this.isListening = false,
    this.speechAvailable = false,
    this.lastWords,
    this.speechStatus,
    this.speechError,
    this.deletedDreamIds = const [],
    this.modifiedDreams = const [],
    this.isRequestingPermission = false,
  });

  HomeState copyWith({
    UserProfile? user,
    List<Dream>? dreams,
    bool? loading,
    DateTime? selectedDate,
    DateTime? addDate,
    bool? isListening,
    bool? speechAvailable,
    String? lastWords,
    String? speechStatus,
    List<String>? deletedDreamIds,
    List<Dream>? modifiedDreams,
    bool? isRequestingPermission,
  }) {
    return HomeState(
      user: user ?? this.user,
      dreams: dreams ?? this.dreams,
      loading: loading ?? this.loading,
      selectedDate: selectedDate ?? this.selectedDate,
      addDate: addDate ?? this.addDate,
      isListening: isListening ?? this.isListening,
      speechAvailable: speechAvailable ?? this.speechAvailable,
      lastWords: lastWords ?? this.lastWords,
      speechStatus: speechStatus ?? this.speechStatus,
      deletedDreamIds: deletedDreamIds ?? this.deletedDreamIds,
      modifiedDreams: modifiedDreams ?? this.modifiedDreams,
      isRequestingPermission:
          isRequestingPermission ?? this.isRequestingPermission,
    );
  }

  Map<String, dynamic> toJson() => {
    'user': user?.toJson(),
    'dreams': dreams.map((e) => e.toJson()).toList(),
    'selectedDate': selectedDate.toIso8601String(),
    'addDate': addDate?.toIso8601String(),
    'deletedDreamIds': deletedDreamIds,
    'modifiedDreams': modifiedDreams.map((e) => e.toJson()).toList(),
    'isRequestingPermission': isRequestingPermission,
  };

  factory HomeState.fromJson(Map<String, dynamic> json) {
    return HomeState(
      user: json['user'] != null ? UserProfile.fromJson(json['user']) : null,
      dreams: (json['dreams'] as List).map((e) => Dream.fromJson(e)).toList(),
      selectedDate: DateTime.parse(json['selectedDate']),
      addDate: json['addDate'] != null ? DateTime.parse(json['addDate']) : null,
      deletedDreamIds:
          (json['deletedDreamIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      modifiedDreams:
          (json['modifiedDreams'] as List<dynamic>?)
              ?.map((e) => Dream.fromJson(e))
              .toList() ??
          const [],
      isRequestingPermission: json['isRequestingPermission'] ?? false,
    );
  }

  @override
  List<Object?> get props => [
    user,
    dreams,
    loading,
    selectedDate,
    addDate,
    isListening,
    speechAvailable,
    lastWords,
    speechStatus,
    speechError,
    deletedDreamIds,
    modifiedDreams,
    isRequestingPermission,
  ];
}
