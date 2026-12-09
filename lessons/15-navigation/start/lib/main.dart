import 'package:flutter/material.dart';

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

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _addContact() {
    if (!_formKey.currentState!.validate()) return;
    final name = _nameController.text.trim();
    setState(() {
      _names.insert(0, name);
      phones[name] = _phoneController.text.trim();
    });
    _nameController.clear();
    _phoneController.clear();
    FocusScope.of(context).unfocus();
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
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(labelText: 'Name'),
                      validator: (value) =>
                          (value == null || value.trim().isEmpty)
                          ? 'Please enter a name'
                          : null,
                    ),
                    TextFormField(
                      controller: _phoneController,
                      decoration: const InputDecoration(labelText: 'Phone'),
                      validator: (value) => (value ?? '').trim().length < 7
                          ? 'At least 7 digits'
                          : null,
                    ),
                    const SizedBox(height: 8),
                    FilledButton(
                      onPressed: _addContact,
                      child: const Text('Add contact'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
