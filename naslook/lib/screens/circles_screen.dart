import 'package:flutter/material.dart';

class CirclesScreen extends StatelessWidget {
  const CirclesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _PlaceholderScaffold(
      title: 'Naslook — Circles',
      todos: <String>[
        'TODO: Create/Join Social, Business, Event, Mobile Circles',
        'TODO: Circle feed (text, images, video, audio)',
        'TODO: Circles rating (cumulative only via Cloud Functions)',
        'TODO: Jobs inside circles only',
      ],
    );
  }
}

class _PlaceholderScaffold extends StatelessWidget {
  const _PlaceholderScaffold({required this.title, required this.todos});

  final String title;
  final List<String> todos;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text('MVP Placeholder', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...todos.map((t) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(children: [const Icon(Icons.check_box_outline_blank, size: 18), const SizedBox(width: 8), Expanded(child: Text(t))]),
                )),
          ],
        ),
      ),
    );
  }
}

