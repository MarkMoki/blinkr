import 'package:flutter/material.dart';
import '../widgets/glass.dart';

class GroupsPage extends StatelessWidget {
  const GroupsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Groups')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.group_add),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemBuilder: (_, i) => GlassContainer(child: Text('Group $i')),
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemCount: 8,
      ),
    );
  }
}

