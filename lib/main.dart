import 'package:flutter/material.dart';
import 'db/preferences_manager.dart';
import 'db/database_manager.dart';
import 'models/journal.dart';
import 'widgets/journal/journal_list.dart';
import 'widgets/journal/journal_entry_form.dart';
import 'widgets/journal/journal_entry_detail.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefsManager = PreferencesManager();
  final dbManager = DatabaseManager();
  final isDarkMode = await prefsManager.getDarkMode();
  runApp(
    MyApp(
      initialDarkMode: isDarkMode,
      preferencesManager: prefsManager,
      databaseManager: dbManager,
    ),
  );
}

class MyApp extends StatefulWidget {
  final bool initialDarkMode;
  final JournalPreferences preferencesManager;
  final JournalDatabase databaseManager;

  const MyApp({
    super.key,
    required this.initialDarkMode,
    required this.preferencesManager,
    required this.databaseManager,
  });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late bool _isDarkMode;

  static const String journalHomeRoute = '/';

  @override
  void initState() {
    super.initState();
    _isDarkMode = widget.initialDarkMode;
  }

  void toggleTheme(bool value) {
    setState(() {
      _isDarkMode = value;
    });
    widget.preferencesManager.setDarkMode(value);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Journal',
      theme: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      initialRoute: journalHomeRoute,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case JournalEntryForm.routeName:
            final Function()? onSave = settings.arguments as Function()?;
            return MaterialPageRoute(
              builder: (context) => JournalEntryForm(
                onSave: onSave ?? () {},
                databaseManager: widget.databaseManager,
              ),
            );
          case JournalEntryDetail.routeName:
            final JournalEntry? entry = settings.arguments as JournalEntry?;
            return MaterialPageRoute(
              builder: (context) => entry != null
                  ? JournalEntryDetail(entry: entry)
                  : const Scaffold(
                      body: Center(child: Text('Error: Entry not found')),
                    ),
            );
          case journalHomeRoute:
          default:
            return MaterialPageRoute(
              builder: (context) => JournalHomeScreen(
                isDarkMode: _isDarkMode,
                toggleTheme: toggleTheme,
                databaseManager: widget.databaseManager,
              ),
            );
        }
      },
    );
  }
}

class JournalHomeScreen extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool) toggleTheme;
  final JournalDatabase databaseManager;

  const JournalHomeScreen({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
    required this.databaseManager,
  });

  @override
  State<JournalHomeScreen> createState() => _JournalHomeScreenState();
}

class _JournalHomeScreenState extends State<JournalHomeScreen> {
  List<JournalEntry> entries = [];
  JournalEntry? selectedEntry;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadEntries();
  }

  Future<void> loadEntries() async {
    final dbEntries = await widget.databaseManager.getJournalEntries();
    setState(() {
      entries = dbEntries;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Journal'),
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.settings),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
        ],
      ),
      endDrawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text('Settings')),
            SwitchListTile(
              title: const Text('Dark Mode'),
              value: widget.isDarkMode,
              onChanged: widget.toggleTheme,
            ),
          ],
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : entries.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.book, size: 100, color: Colors.grey),
                  const Text('Welcome to your Journal!'),
                ],
              ),
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth >= 800) {
                  return Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: JournalList(
                          entries: entries,
                          onTap: (entry) {
                            setState(() {
                              selectedEntry = entry;
                            });
                          },
                        ),
                      ),
                      VerticalDivider(width: 1),
                      Expanded(
                        flex: 2,
                        child: selectedEntry == null
                            ? const Center(child: Text('Select an entry'))
                            : JournalEntryDetail(entry: selectedEntry!),
                      ),
                    ],
                  );
                } else {
                  return JournalList(
                    entries: entries,
                    onTap: (entry) async {
                      await Navigator.of(context).pushNamed(
                        JournalEntryDetail.routeName,
                        arguments: entry,
                      );
                    },
                  );
                }
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.of(
            context,
          ).pushNamed(JournalEntryForm.routeName, arguments: loadEntries);
        },
      ),
    );
  }
}
