import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = await getDatabasesPath();
    return openDatabase(
      join(path, 'posts.db'),
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE posts (
            id INTEGER PRIMARY KEY,
            json TEXT
          )
        ''');
      },
      version: 1,
    );
  }

  Future<void> savePost(String json) async {
    final db = await database;
    await db.insert(
      'posts',
      {'json': json},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<String?> getPost() async {
    final db = await database;
    final result = await db.query('posts', limit: 1);
    if (result.isNotEmpty) {
      return result.first['json'] as String?;
    }
    return null;
  }

  Future<void> clearPosts() async {
    final db = await database;
    await db.delete('posts');
  }
}
