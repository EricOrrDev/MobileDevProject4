import 'package:flutter/material.dart';
import '../../db/database_manager.dart';
import '../../models/journal.dart';

class JournalEntryForm extends StatefulWidget {
  static const String routeName = 'new_entry';
  final VoidCallback onSave;
  final JournalDatabase databaseManager;

  const JournalEntryForm({
    super.key,
    required this.onSave,
    required this.databaseManager,
  });

  @override
  State<JournalEntryForm> createState() => _JournalEntryFormState();
}

class _JournalEntryFormState extends State<JournalEntryForm> {
  final _formKey = GlobalKey<FormState>();

  String _title = '';
  String _body = '';
  int _rating = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Journal Entry')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Title'),
                onSaved: (value) => _title = value?.trim() ?? '',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Body'),
                onSaved: (value) => _body = value?.trim() ?? '',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a body';
                  }
                  return null;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Rating (1-4)'),
                keyboardType: TextInputType.number,
                onSaved: (value) =>
                    _rating = int.tryParse(value?.trim() ?? '1') ?? 1,
                validator: (value) {
                  final trimmedValue = value?.trim() ?? '';
                  if (trimmedValue.isEmpty) {
                    return 'Please enter a rating';
                  }
                  final n = int.tryParse(trimmedValue);
                  if (n == null) {
                    return 'Please enter an integer';
                  }
                  if (n < 1 || n > 4) {
                    return 'Rating must be between 1 and 4';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                        final navigator = Navigator.of(context);
                        final newEntry = JournalEntry(
                          title: _title,
                          body: _body,
                          rating: _rating,
                          date: DateTime.now(),
                        );
                        await widget.databaseManager.saveJournalEntry(newEntry);
                        widget.onSave();
                        navigator.pop();
                      }
                    },
                    child: const Text('Save Entry'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
