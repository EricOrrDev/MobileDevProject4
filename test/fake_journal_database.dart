import 'package:project4/db/database_manager.dart';
import 'package:project4/models/journal.dart';

class FakeJournalDatabase implements JournalDatabase {
  List<JournalEntry> entries = [];

  @override
  Future<List<JournalEntry>> getJournalEntries() async {
    return List.from(entries.reversed);
  }

  @override
  Future<void> saveJournalEntry(JournalEntry entry) async {
    entries.add(entry);
  }
}
