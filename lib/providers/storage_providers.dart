import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'auth_providers.dart';

final storageProvider = Provider<SupabaseStorageClient>((ref) {
  final client = ref.watch(supabaseClientProvider);
  return client.storage;
});

final uploadAvatarProvider = Provider((ref) {
  final storage = ref.watch(storageProvider);
  return (String userId, File file) async {
    final path = 'avatars/$userId.png';
    await storage.from('public').upload(path, file, fileOptions: const FileOptions(upsert: true));
    final url = storage.from('public').getPublicUrl(path);
    return url;
  };
});

