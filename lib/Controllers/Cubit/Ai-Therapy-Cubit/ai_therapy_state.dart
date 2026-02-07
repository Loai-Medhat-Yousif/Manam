part of 'ai_therapy_cubit.dart';

class TherapistState extends Equatable {
  final List<ChatMessage> messages;
  final bool loading;
  final bool aiThinking;
  final bool hasMore;
  final String? error;

  const TherapistState({
    required this.messages,
    required this.loading,
    this.aiThinking = false,
    required this.hasMore,
    this.error,
  });

  TherapistState copyWith({
    List<ChatMessage>? messages,
    bool? loading,
    bool? aiThinking,
    bool? hasMore,
    String? error,
  }) {
    return TherapistState(
      messages: messages ?? this.messages,
      loading: loading ?? this.loading,
      aiThinking: aiThinking ?? this.aiThinking,
      hasMore: hasMore ?? this.hasMore,
      error: error ?? this.error,
    );
  }

  factory TherapistState.initial() => const TherapistState(
    messages: [],
    loading: false,
    aiThinking: false,
    hasMore: true,
    error: null,
  );

  @override
  List<Object?> get props => [messages, loading, aiThinking, hasMore, error];
}
