import 'package:flutter/material.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (_, i) => ListTile(
          leading: const Icon(Icons.notifications_active),
          title: Text('Notification $i'),
          trailing: IconButton(onPressed: () {}, icon: const Icon(Icons.done)),
        ),
      ),
    );
  }
}

