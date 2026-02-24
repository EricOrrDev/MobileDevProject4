import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/journal.dart';

class JournalList extends StatelessWidget {
  final List<JournalEntry> entries;
  final Function(JournalEntry) onTap;

  const JournalList({super.key, required this.entries, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: entries.length,
      itemBuilder: (context, index) {
        final entry = entries[index];
        return ListTile(
          title: Text(entry.title),
          subtitle: Text(DateFormat('EEEE, MMMM d, yyyy').format(entry.date)),
          onTap: () => onTap(entry),
        );
      },
    );
  }
}
