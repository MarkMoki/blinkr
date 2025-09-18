import 'package:flutter/material.dart';
import '../widgets/glass.dart';

class ThemeCustomizerPage extends StatefulWidget {
  const ThemeCustomizerPage({super.key});

  @override
  State<ThemeCustomizerPage> createState() => _ThemeCustomizerPageState();
}

class _ThemeCustomizerPageState extends State<ThemeCustomizerPage> {
  double _frost = 0.35;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Theme & Appearance')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GlassContainer(
              opacity: _frost,
              child: const SizedBox(height: 120, child: Center(child: Text('Preview'))),
            ),
            const SizedBox(height: 12),
            Text('Frost level: ${_frost.toStringAsFixed(2)}'),
            Slider(
              value: _frost,
              min: 0.2,
              max: 0.6,
              onChanged: (v) => setState(() => _frost = v),
            )
          ],
        ),
      ),
    );
  }
}

