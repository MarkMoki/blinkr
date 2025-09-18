import 'package:flutter/material.dart';
import '../widgets/glass.dart';

class CallsPage extends StatelessWidget {
  const CallsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Voice / Video Call')),
      body: Center(
        child: GlassContainer(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(radius: 48, child: Icon(Icons.person, size: 40)),
              const SizedBox(height: 16),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  CircleAvatar(backgroundColor: Colors.red, child: Icon(Icons.call_end)),
                  SizedBox(width: 16),
                  CircleAvatar(child: Icon(Icons.mic_off)),
                  SizedBox(width: 16),
                  CircleAvatar(child: Icon(Icons.videocam_off)),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

