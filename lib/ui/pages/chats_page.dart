import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/glass.dart';

class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chats')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.chat),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemBuilder: (_, i) => GestureDetector(
          onTap: () => context.go('/chats/chat?id=$i'),
          child: GlassContainer(
            child: Row(
              children: [
                const CircleAvatar(radius: 24, child: Icon(Icons.person)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Contact $i', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 4),
                      Text('Last message preview...', style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Text('2m'),
              ],
            ),
          ),
        ),
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemCount: 12,
      ),
    );
  }
}

