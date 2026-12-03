import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: GesturesPage()));
}

class GesturesPage extends StatefulWidget {
  const GesturesPage({super.key});

  @override
  State<GesturesPage> createState() => _GesturesPageState();
}

class _GesturesPageState extends State<GesturesPage> {
  Color _background = Colors.white;

  void _setBackground(Color color) {
    setState(() {
      _background = color;
    });
  }

  void _say(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(title: const Text('Buttons and gestures')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Wrap(
              spacing: 8,
              children: [
                ElevatedButton(
                  onPressed: () => _setBackground(Colors.amber.shade100),
                  child: const Text('Amber'),
                ),
                FilledButton(
                  onPressed: () => _setBackground(Colors.teal.shade100),
                  child: const Text('Teal'),
                ),
                TextButton(
                  onPressed: () => _setBackground(Colors.white),
                  child: const Text('White'),
                ),
                IconButton(
                  onPressed: () => _setBackground(Colors.pink.shade100),
                  icon: const Icon(Icons.palette),
                ),
                const ElevatedButton(onPressed: null, child: Text('Disabled')),
              ],
            ),
            const SizedBox(height: 24),
            GestureDetector(
              onTap: () => _say('Tap'),
              onDoubleTap: () => _say('Double tap'),
              onLongPress: () => _say('Long press'),
              child: Container(
                height: 120,
                alignment: Alignment.center,
                color: Colors.indigo.shade100,
                child: const Text('Tap, double tap or long press me'),
              ),
            ),
            const SizedBox(height: 24),
            Material(
              color: Colors.indigo.shade50,
              child: InkWell(
                onTap: () => _say('Ripple!'),
                child: const SizedBox(
                  height: 120,
                  child: Center(child: Text('I have a ripple')),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
