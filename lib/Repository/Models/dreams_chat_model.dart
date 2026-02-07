import 'package:equatable/equatable.dart';

class ChatMessage extends Equatable {
  final String id;
  final String role;
  final String message;
  final DateTime createdAt;

  const ChatMessage({
    required this.id,
    required this.role,
    required this.message,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, role, message, createdAt];

  Map<String, dynamic> toMap() => {
    'id': id,
    'role': role,
    'message': message,
    'created_at': createdAt.toIso8601String(),
  };

  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      id: map['id'],
      role: map['role'],
      message: map['message'],
      createdAt: DateTime.parse(map['created_at']),
    );
  }
}
