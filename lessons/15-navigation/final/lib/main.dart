import 'package:flutter/material.dart';

import 'add_contact_page.dart';
import 'contact_detail_page.dart';

void main() {
  runApp(const MaterialApp(home: ContactsPage()));
}

final phones = {for (var i = 1; i <= 100; i++) 'Contact $i': '555-${1000 + i}'};
final favorites = {for (var i = 3; i <= 100; i += 10) 'Contact $i'};

class ContactsPage extends StatefulWidget {
  const ContactsPage({super.key});

  @override
  State<ContactsPage> createState() => _ContactsPageState();
}

class _ContactsPageState extends State<ContactsPage> {
  final List<String> _names = phones.keys.toList();
  bool _favoritesOnly = false;

  Future<void> _openAddPage() async {
    final entry = await Navigator.push<MapEntry<String, String>>(
      context,
      MaterialPageRoute(builder: (context) => const AddContactPage()),
    );
    if (entry == null) return;
    setState(() {
      _names.insert(0, entry.key);
      phones[entry.key] = entry.value;
    });
  }

  void _openDetail(String name) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ContactDetailPage(name: name, phone: phones[name]!),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shown = _favoritesOnly
        ? _names.where((name) => favorites.contains(name)).toList()
        : _names;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contacts'),
        actions: [
          IconButton(
            onPressed: () => setState(() => _favoritesOnly = !_favoritesOnly),
            icon: Icon(_favoritesOnly ? Icons.star : Icons.star_border),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddPage,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          if (_favoritesOnly)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              color: Colors.amber.shade100,
              child: Text('Showing ${shown.length} favorites'),
            ),
          Expanded(
            child: ListView.separated(
              itemCount: shown.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final name = shown[index];
                return ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(name),
                  subtitle: Text(phones[name]!),
                  trailing: favorites.contains(name)
                      ? const Icon(Icons.star, color: Colors.amber)
                      : null,
                  onTap: () => _openDetail(name),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
