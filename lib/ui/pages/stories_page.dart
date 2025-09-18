import 'package:flutter/material.dart';

class StoriesPage extends StatelessWidget {
  const StoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Status / Stories')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, i) => Column(
          children: const [
            CircleAvatar(radius: 32),
            SizedBox(height: 8),
            Text('User')
          ],
        ),
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemCount: 12,
      ),
    );
  }
}

