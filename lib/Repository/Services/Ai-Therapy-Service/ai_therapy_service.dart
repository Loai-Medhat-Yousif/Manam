import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:manam/Repository/Models/dreams_chat_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

class TherapistService {
  final SupabaseClient supabase;
  final http.Client httpClient;

  TherapistService(this.supabase, this.httpClient);

  static const _endpoint = 'https://openrouter.ai/api/v1/chat/completions';

  static const _apiKey =
      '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';

  Future<ChatMessage> askTherapist(List<ChatMessage> history) async {
    final response = await httpClient.post(
      Uri.parse(_endpoint),
      headers: {
        'Authorization': 'Bearer $_apiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "model": "deepseek/deepseek-r1-0528:free",
        "messages": history
            .map((e) => {"role": e.role, "content": e.message})
            .toList(),
      }),
    );

    final data = jsonDecode(response.body);

    return ChatMessage(
      id: const Uuid().v4(),
      role: 'assistant',
      message: data['choices'][0]['message']['content'],
      createdAt: DateTime.now(),
    );
  }

  Future<void> saveMessage(ChatMessage msg) async {
    await supabase.from('dream_chats').insert({
      ...msg.toMap(),
      'user_id': supabase.auth.currentUser!.id,
    });
  }

  Future<List<ChatMessage>> fetchChats({
    required int limit,
    required int offset,
  }) async {
    final res = await supabase
        .from('dream_chats')
        .select()
        .eq('user_id', supabase.auth.currentUser!.id)
        .order('created_at')
        .range(offset, offset + limit - 1);

    return res.map(ChatMessage.fromMap).toList();
  }

  Future<void> deleteMessage(String messageId) async {
    await supabase.from('dream_chats').delete().eq('id', messageId);
  }

  Future<void> deleteAllMessages() async {
    final userId = supabase.auth.currentUser!.id;

    await supabase.from('dream_chats').delete().eq('user_id', userId);
  }
}
