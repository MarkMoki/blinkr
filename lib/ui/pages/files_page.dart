import 'package:flutter/material.dart';

class FilesPage extends StatelessWidget {
  const FilesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shared Files')),
      body: ListView.builder(
        itemCount: 20,
        itemBuilder: (_, i) => const ListTile(
          leading: Icon(Icons.insert_drive_file),
          title: Text('Document.pdf'),
        ),
      ),
    );
  }
}

