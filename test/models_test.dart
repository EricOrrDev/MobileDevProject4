import 'package:flutter_test/flutter_test.dart';
import 'package:project4/models/journal.dart';

void main() {
  group('JournalEntry', () {
    test('toMap() returns a valid map', () {
      final now = DateTime.now();
      final entry = JournalEntry(
        id: 1,
        title: 'Test Title',
        body: 'Test Body',
        rating: 3,
        date: now,
      );

      final map = entry.toMap();

      expect(map['id'], 1);
      expect(map['title'], 'Test Title');
      expect(map['body'], 'Test Body');
      expect(map['rating'], 3);
      expect(map['date'], now.toIso8601String());
    });

    test('fromMap() returns a valid JournalEntry', () {
      final now = DateTime.now();
      final map = {
        'id': 1,
        'title': 'Test Title',
        'body': 'Test Body',
        'rating': 3,
        'date': now.toIso8601String(),
      };

      final entry = JournalEntry.fromMap(map);

      expect(entry.id, 1);
      expect(entry.title, 'Test Title');
      expect(entry.body, 'Test Body');
      expect(entry.rating, 3);
      expect(entry.date, now);
    });
  });
}
