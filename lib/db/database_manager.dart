import 'package:flutter/services.dart' show rootBundle;
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/journal.dart';

abstract class JournalDatabase {
  Future<void> saveJournalEntry(JournalEntry entry);
  Future<List<JournalEntry>> getJournalEntries();
}

class DatabaseManager implements JournalDatabase {
  static const String databaseName = 'journal.db';
  static const String tableName = 'journal_entries';
  static const String schemaPath = 'assets/schema.sql.txt';

  static DatabaseManager? _instance;
  static Database? _database;

  DatabaseManager._internal();

  factory DatabaseManager() {
    _instance ??= DatabaseManager._internal();
    return _instance!;
  }

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, databaseName);
    final schema = await rootBundle.loadString(schemaPath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(schema);
      },
    );
  }

  @override
  Future<void> saveJournalEntry(JournalEntry entry) async {
    final db = await database;
    await db.insert(
      tableName,
      entry.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<List<JournalEntry>> getJournalEntries() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(tableName, orderBy: 'date DESC');
    return List.generate(maps.length, (i) {
      return JournalEntry.fromMap(maps[i]);
    });
  }
}
