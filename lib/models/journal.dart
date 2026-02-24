class JournalEntry {
  final int? id;
  final String title;
  final String body;
  final int rating;
  final DateTime date;

  JournalEntry({
    this.id,
    required this.title,
    required this.body,
    required this.rating,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'rating': rating,
      'date': date.toIso8601String(),
    };
  }

  factory JournalEntry.fromMap(Map<String, dynamic> map) {
    return JournalEntry(
      id: map['id'],
      title: map['title'],
      body: map['body'],
      rating: map['rating'],
      date: DateTime.parse(map['date']),
    );
  }
}

class Journal {
  final List<JournalEntry> entries;

  Journal({required this.entries});

  bool get isEmpty => entries.isEmpty;
}
