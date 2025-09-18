import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'router/routes.dart';
import 'theme/blinkr_theme.dart';
import 'services/supabase_service.dart';
import 'services/hive_service.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.ensureInitialized();
  await NotificationService.ensureInitialized();
  await SupabaseService.ensureInitialized();
  runApp(const ProviderScope(child: BlinkrApp()));
}

class BlinkrApp extends ConsumerWidget {
  const BlinkrApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = BlinkrTheme.dark();
    return MaterialApp.router(
      title: 'Blinkr',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: theme.light,
      darkTheme: theme.dark,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
