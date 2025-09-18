import 'package:flutter/material.dart';
import '../widgets/glass.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(radius: 48, child: Icon(Icons.person, size: 40)),
            const SizedBox(height: 16),
            GlassContainer(child: Text('Name: User')),
            const SizedBox(height: 12),
            GlassContainer(child: Text('Status: Available')),
          ],
        ),
      ),
    );
  }
}

