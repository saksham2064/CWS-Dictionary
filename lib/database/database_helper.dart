import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'dictionary.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE words (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        word TEXT UNIQUE,
        meaning TEXT,
        synonyms TEXT,
        antonyms TEXT,
        partOfSpeech TEXT,
        example TEXT
      )
    ''');
  }

  Future<void> insertWord(Map<String, dynamic> wordData) async {
    final db = await instance.database;
    await db.insert(
      'words',
      wordData,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Map<String, dynamic>?> getWord(String word) async {
    final db = await instance.database;
    final List<Map<String, dynamic>> results =
        await db.query('words', where: 'word = ?', whereArgs: [word]);

    return results.isNotEmpty ? results.first : null;
  }

  Future<List<Map<String, dynamic>>> getAllWords() async {
    final db = await instance.database;
    return await db.query('words', orderBy: 'id DESC');
  }
}
