import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:project4/widgets/journal/journal_entry_form.dart';
import 'fake_journal_database.dart';

void main() {
  testWidgets('JournalEntryForm trims input and handles whitespace in rating', (WidgetTester tester) async {
    final fakeDb = FakeJournalDatabase();
    bool onSaveCalled = false;

    await tester.pumpWidget(MaterialApp(
      home: JournalEntryForm(
        onSave: () => onSaveCalled = true,
        databaseManager: fakeDb,
      ),
    ));

    // Find the text fields
    final titleField = find.byType(TextFormField).at(0);
    final bodyField = find.byType(TextFormField).at(1);
    final ratingField = find.byType(TextFormField).at(2);
    final saveButton = find.text('Save Entry');

    // Enter values with whitespace
    await tester.enterText(titleField, '  My Title  ');
    await tester.enterText(bodyField, '  My Body text  ');
    await tester.enterText(ratingField, '  3  ');

    // Tap Save
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    // Verify results
    expect(onSaveCalled, isTrue);
    expect(fakeDb.entries.length, 1);
    final savedEntry = fakeDb.entries.first;
    expect(savedEntry.title, 'My Title');
    expect(savedEntry.body, 'My Body text');
    expect(savedEntry.rating, 3);
  });

  testWidgets('JournalEntryForm validation rejects whitespace-only title', (WidgetTester tester) async {
    final fakeDb = FakeJournalDatabase();
    await tester.pumpWidget(MaterialApp(
      home: JournalEntryForm(
        onSave: () {},
        databaseManager: fakeDb,
      ),
    ));

    await tester.enterText(find.byType(TextFormField).at(0), '   ');
    await tester.tap(find.text('Save Entry'));
    await tester.pump();

    expect(find.text('Please enter a title'), findsOneWidget);
  });

  testWidgets('JournalEntryForm validation rejects non-integer rating', (WidgetTester tester) async {
    final fakeDb = FakeJournalDatabase();
    await tester.pumpWidget(MaterialApp(
      home: JournalEntryForm(
        onSave: () {},
        databaseManager: fakeDb,
      ),
    ));

    await tester.enterText(find.byType(TextFormField).at(2), 'abc');
    await tester.tap(find.text('Save Entry'));
    await tester.pump();

    expect(find.text('Please enter an integer'), findsOneWidget);
  });

  testWidgets('JournalEntryForm validation rejects out of range rating', (WidgetTester tester) async {
    final fakeDb = FakeJournalDatabase();
    await tester.pumpWidget(MaterialApp(
      home: JournalEntryForm(
        onSave: () {},
        databaseManager: fakeDb,
      ),
    ));

    await tester.enterText(find.byType(TextFormField).at(2), '5');
    await tester.tap(find.text('Save Entry'));
    await tester.pump();

    expect(find.text('Rating must be between 1 and 4'), findsOneWidget);
  });
}
