import 'package:flutter_test/flutter_test.dart';
import 'package:project4/main.dart';
import 'package:project4/models/journal.dart';
import 'fake_journal_database.dart';
import 'fake_journal_preferences.dart';

void main() {
  testWidgets('Journal displays welcome message when empty', (WidgetTester tester) async {
    final fakeDb = FakeJournalDatabase();
    final fakePrefs = FakeJournalPreferences();

    await tester.pumpWidget(MyApp(
      initialDarkMode: false,
      databaseManager: fakeDb,
      preferencesManager: fakePrefs,
    ));

    await tester.pump(); // Allow state to update

    expect(find.text('Welcome to your Journal!'), findsOneWidget);
  });

  testWidgets('Journal displays entry when added', (WidgetTester tester) async {
    final fakeDb = FakeJournalDatabase();
    final fakePrefs = FakeJournalPreferences();
    
    final entry = JournalEntry(
      title: 'Test Title',
      body: 'Test Body',
      rating: 4,
      date: DateTime.now(),
    );
    await fakeDb.saveJournalEntry(entry);

    await tester.pumpWidget(MyApp(
      initialDarkMode: false,
      databaseManager: fakeDb,
      preferencesManager: fakePrefs,
    ));

    await tester.pump();

    expect(find.text('Test Title'), findsOneWidget);
    expect(find.text('Welcome to your Journal!'), findsNothing);
  });
}
