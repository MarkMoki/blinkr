import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'auth_providers.dart';

class ChatMessage {
  final String id;
  final String chatId;
  final String senderId;
  final String? content;
  final String? mediaUrl;
  final DateTime createdAt;

  ChatMessage({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.createdAt,
    this.content,
    this.mediaUrl,
  });

  factory ChatMessage.fromMap(Map<String, dynamic> m) {
    return ChatMessage(
      id: m['id'] as String,
      chatId: m['chat_id'] as String,
      senderId: m['sender_id'] as String,
      content: m['content'] as String?,
      mediaUrl: m['media_url'] as String?,
      createdAt: DateTime.parse(m['created_at'] as String),
    );
  }
}

final messagesStreamProvider = StreamProvider.family<List<ChatMessage>, String>((ref, chatId) async* {
  final client = ref.watch(supabaseClientProvider);
  final controller = StreamController<List<ChatMessage>>();

  Future<void> loadInitial() async {
    final resp = await client.from('messages').select().eq('chat_id', chatId).order('created_at');
        final list = resp.cast<Map<String, dynamic>>().map(ChatMessage.fromMap).toList();
    controller.add(list);
  }

  await loadInitial();

  final channel = client
      .channel('public:messages:chat_$chatId')
      .onPostgresChanges(
        event: PostgresChangeEvent.insert,
        schema: 'public',
        table: 'messages',
        filter: PostgresChangeFilter(
          type: PostgresChangeFilterType.eq,
          column: 'chat_id',
          value: chatId,
        ),
        callback: (payload) async {
          final row = payload.newRecord as Map<String, dynamic>;
          final current = await controller.stream.first;
          final next = [...current, ChatMessage.fromMap(row)];
          controller.add(next);
        },
      )
      .subscribe();

  ref.onDispose(() async {
    await client.removeChannel(channel);
    await controller.close();
  });

  yield* controller.stream;
});

final sendMessageProvider = Provider((ref) {
  final client = ref.watch(supabaseClientProvider);
  return ({required String chatId, required String content}) async {
    final uid = client.auth.currentUser?.id;
    if (uid == null) return;
    await client.from('messages').insert({
      'chat_id': chatId,
      'sender_id': uid,
      'content': content,
    });
  };
});

