import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: ContactsPage()));
}

final names = List.generate(100, (i) => 'Contact ${i + 1}');

class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: ListView.separated(
        itemCount: names.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.person),
            title: Text(names[index]),
            subtitle: Text('555-${1000 + index}'),
            trailing: const Icon(Icons.chevron_right),
          );
        },
      ),
    );
  }
}
