import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/habit.dart';
import '../state/habit_store.dart';

class AddHabitPage extends StatefulWidget {
  const AddHabitPage({super.key, this.habit});

  /// The habit to edit, or null to add a new one.
  final Habit? habit;

  @override
  State<AddHabitPage> createState() => _AddHabitPageState();
}

class _AddHabitPageState extends State<AddHabitPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  String _iconKey = habitIcons.keys.first;

  @override
  void initState() {
    super.initState();
    final habit = widget.habit;
    if (habit != null) {
      _nameController.text = habit.name;
      _iconKey = habit.iconKey;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final store = context.read<HabitStore>();
    final name = _nameController.text.trim();
    final habit = widget.habit;
    if (habit == null) {
      store.add(
        Habit(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          name: name,
          iconKey: _iconKey,
          createdAt: DateTime.now(),
        ),
      );
    } else {
      store.update(habit, name: name, iconKey: _iconKey);
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.habit == null ? 'New habit' : 'Edit habit'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Name',
                hintText: 'e.g. Drink water',
              ),
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _save(),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a name';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            Text('Icon', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final entry in habitIcons.entries)
                  ChoiceChip(
                    label: Icon(entry.value),
                    showCheckmark: false,
                    selected: entry.key == _iconKey,
                    onSelected: (_) => setState(() => _iconKey = entry.key),
                  ),
              ],
            ),
            const SizedBox(height: 32),
            FilledButton(onPressed: _save, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}
