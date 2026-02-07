import 'package:equatable/equatable.dart';

class Dream extends Equatable {
  final String id;
  final String userId;
  final DateTime date;
  final String content;
  final bool synced;

  const Dream({
    required this.id,
    required this.userId,
    required this.date,
    required this.content,
    this.synced = false,
  });

  Dream copyWith({
    bool? synced,
    String? id,
    String? userId,
    DateTime? date,
    String? content,
  }) {
    return Dream(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      date: date ?? this.date,
      content: content ?? this.content,
      synced: synced ?? this.synced,
    );
  }

  factory Dream.fromJson(Map<String, dynamic> json) {
    return Dream(
      id: json['id'],
      userId: json['userId'],
      date: DateTime.parse(json['date']),
      content: json['content'],
      synced: json['synced'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'date': date.toIso8601String(),
    'content': content,
    'synced': synced,
  };

  @override
  List<Object?> get props => [id, userId, date, content, synced];
}
