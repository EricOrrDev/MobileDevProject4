import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/journal.dart';

class JournalEntryDetail extends StatelessWidget {
  static const String routeName = 'journal_entry_detail';
  final JournalEntry entry;

  const JournalEntryDetail({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(DateFormat('EEEE, MMMM d, yyyy').format(entry.date)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                entry.title,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 10),
              Text(entry.body, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 20),
              Text(
                'Rating: ${entry.rating}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
