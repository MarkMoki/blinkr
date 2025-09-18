import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../ui/pages/splash_page.dart';
import '../ui/pages/onboarding_page.dart';
import '../ui/pages/auth_page.dart';
import '../ui/pages/chats_page.dart';
import '../ui/pages/chat_window_page.dart';
import '../ui/pages/contacts_page.dart';
import '../ui/pages/settings_page.dart';
import '../ui/pages/calls_page.dart';
import '../ui/pages/media_page.dart';
import '../ui/pages/activity_page.dart';
import '../ui/pages/profile_page.dart';
import '../ui/pages/stories_page.dart';
import '../ui/pages/search_page.dart';
import '../ui/pages/groups_page.dart';
import '../ui/pages/payments_page.dart';
import '../ui/pages/theme_customizer_page.dart';
import '../ui/pages/notifications_page.dart';
import '../ui/pages/media_gallery_page.dart';
import '../ui/pages/files_page.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: <RouteBase>[
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/auth',
        name: 'auth',
        builder: (context, state) => const AuthPage(),
      ),
      GoRoute(
        path: '/chats',
        name: 'chats',
        builder: (context, state) => const ChatsPage(),
        routes: [
          GoRoute(
            path: 'chat',
            name: 'chat',
            builder: (context, state) {
              final chatId = state.uri.queryParameters['id'] ?? '';
              return ChatWindowPage(chatId: chatId);
            },
          )
        ],
      ),
      GoRoute(path: '/contacts', name: 'contacts', builder: (_, __) => const ContactsPage()),
      GoRoute(path: '/settings', name: 'settings', builder: (_, __) => const SettingsPage()),
      GoRoute(path: '/calls', name: 'calls', builder: (_, __) => const CallsPage()),
      GoRoute(path: '/media', name: 'media', builder: (_, __) => const MediaPage()),
      GoRoute(path: '/activity', name: 'activity', builder: (_, __) => const ActivityPage()),
      GoRoute(path: '/profile', name: 'profile', builder: (_, __) => const ProfilePage()),
      GoRoute(path: '/stories', name: 'stories', builder: (_, __) => const StoriesPage()),
      GoRoute(path: '/search', name: 'search', builder: (_, __) => const SearchPage()),
      GoRoute(path: '/groups', name: 'groups', builder: (_, __) => const GroupsPage()),
      GoRoute(path: '/payments', name: 'payments', builder: (_, __) => const PaymentsPage()),
      GoRoute(path: '/theme', name: 'theme', builder: (_, __) => const ThemeCustomizerPage()),
      GoRoute(path: '/notifications', name: 'notifications', builder: (_, __) => const NotificationsPage()),
      GoRoute(path: '/gallery', name: 'gallery', builder: (_, __) => const MediaGalleryPage()),
      GoRoute(path: '/files', name: 'files', builder: (_, __) => const FilesPage()),
    ],
  );
});

