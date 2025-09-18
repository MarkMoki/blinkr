import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/glass.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      _panel('Private & Secure', 'End-to-end encrypted chats with neon style.'),
      _panel('Realtime', 'Instant sync with Supabase Realtime.'),
      _panel('Media & Calls', 'Share media and jump on voice/video calls.'),
    ];
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0B1020), Color(0xFF090C14)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          PageView.builder(
            itemCount: pages.length,
            itemBuilder: (_, i) => Center(child: pages[i]),
          ),
          Positioned(
            left: 24,
            right: 24,
            bottom: 48,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00FFFF),
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () => context.go('/auth'),
              child: const Text('Get Started'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _panel(String title, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: GlassContainer(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(desc, style: const TextStyle(fontSize: 16, color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}

