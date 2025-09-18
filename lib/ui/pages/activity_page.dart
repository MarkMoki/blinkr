import 'package:flutter/material.dart';
import '../widgets/glass.dart';

class ActivityPage extends StatelessWidget {
  const ActivityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Activity')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemBuilder: (_, i) => GlassContainer(
          child: Row(
            children: [
              const Icon(Icons.notifications),
              const SizedBox(width: 12),
              Expanded(child: Text('Event $i')),
              IconButton(onPressed: () {}, icon: const Icon(Icons.mark_email_read))
            ],
          ),
        ),
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemCount: 15,
      ),
    );
  }
}

