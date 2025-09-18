import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart';

class SupabaseService {
  static SupabaseClient get client => Supabase.instance.client;

  static Future<void> ensureInitialized() async {
    // Accept both SUPABASE_* and NEXT_PUBLIC_SUPABASE_* dart-define names
    const urlA = String.fromEnvironment('SUPABASE_URL');
    const urlB = String.fromEnvironment('NEXT_PUBLIC_SUPABASE_URL');
    const keyA = String.fromEnvironment('SUPABASE_ANON_KEY');
    const keyB = String.fromEnvironment('NEXT_PUBLIC_SUPABASE_ANON_KEY');
    final supabaseUrl = (urlA.isNotEmpty ? urlA : urlB).isNotEmpty
        ? (urlA.isNotEmpty ? urlA : urlB)
        : 'https://YOUR-PROJECT.supabase.co';
    final supabaseAnonKey = (keyA.isNotEmpty ? keyA : keyB).isNotEmpty
        ? (keyA.isNotEmpty ? keyA : keyB)
        : 'YOUR-ANON-KEY';
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
      realtimeClientOptions: const RealtimeClientOptions(
        logLevel: kReleaseMode ? RealtimeLogLevel.warn : RealtimeLogLevel.info,
      ),
    );
  }
}

