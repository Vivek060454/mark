import 'dart:convert';

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelperV2 {
  static final DatabaseHelperV2 _instance = DatabaseHelperV2._internal();
  static Database? _database;

  factory DatabaseHelperV2() => _instance;

  DatabaseHelperV2._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = await getDatabasesPath();
    return openDatabase(
      join(path, 'app_data.db'),
      onCreate: (db, version) async {
        // Create the posts table
        await db.execute('''
          CREATE TABLE posts (
            id INTEGER PRIMARY KEY,
            json TEXT
          )
        ''');

        // Create the home_banner table
        await db.execute('''
          CREATE TABLE home_banner (
            id INTEGER PRIMARY KEY,
            json TEXT
          )
        ''');

        // Create the score_card table
        await db.execute('''
          CREATE TABLE score_card (
            id INTEGER PRIMARY KEY,
            json TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE privacy_policy (
            id INTEGER PRIMARY KEY,
            json TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE pending_posts (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            caption TEXT NOT NULL,
            mediaFiles TEXT NOT NULL
          )
        ''');
        await db.execute('''
  CREATE TABLE pending_edit_posts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    post_id INT NOT NULL,
    caption TEXT NOT NULL,
    mediaFiles TEXT NOT NULL
  )
''');
      },
      version: 6,
    );
  }

  // Save post to database
  Future<void> savePost(String json) async {
    final db = await database;
    await db.insert(
      'posts',
      {'json': json},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Get the post from database
  Future<String?> getPost() async {
    final db = await database;
    final result = await db.query('posts', limit: 1);
    if (result.isNotEmpty) {
      return result.first['json'] as String?;
    }
    return null;
  }

  // Clear the posts table
  Future<void> clearPosts() async {
    final db = await database;
    await db.delete('posts');
  }

  // Save home banner to database
  Future<void> saveHomeBanner(String json) async {
    final db = await database;
    await db.insert(
      'home_banner',
      {'json': json},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Get the home banner from database
  Future<String?> getHomeBanner() async {
    final db = await database;
    final result = await db.query('home_banner', limit: 1);
    if (result.isNotEmpty) {
      return result.first['json'] as String?;
    }
    return null;
  }

  // Clear the home banner table
  Future<void> clearHomeBanner() async {
    final db = await database;
    await db.delete('home_banner');
  }

  // Save score card to database
  Future<void> saveScoreCard(String json) async {
    final db = await database;
    await db.insert(
      'score_card',
      {'json': json},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Get the score card from database
  Future<String?> getScoreCard() async {
    final db = await database;
    final result = await db.query('score_card', limit: 1);
    if (result.isNotEmpty) {
      return result.first['json'] as String?;
    }
    return null;
  }

  // Clear the score card table
  Future<void> clearScoreCard() async {
    final db = await database;
    await db.delete('score_card');
  }

  Future<void> savePrivacyPolicy(String json) async {
    final db = await database;
    await db.insert(
      'privacy_policy',
      {'json': json},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Get Privacy Policy from database
  Future<String?> getPrivacyPolicy() async {
    final db = await database;
    final result = await db.query('privacy_policy', limit: 1);
    if (result.isNotEmpty) {
      return result.first['json'] as String?;
    }
    return null;
  }

  // Clear Privacy Policy table
  Future<void> clearPrivacyPolicy() async {
    final db = await database;
    await db.delete('privacy_policy');
  }

  Future<void> savePendingPost(Map<String, dynamic> post) async {
    final db = await database;
    await db.insert('pending_posts', {
      'caption': post['caption'],
      'mediaFiles': jsonEncode(post['mediaFiles']),
    });
  }

  Future<List<Map<String, dynamic>>> getPendingPosts() async {
    final db = await database;
    final result = await db.query('pending_posts');

    return result
        .map((post) => {
              'caption': post['caption'] as String? ?? '',
              'mediaFiles': post['mediaFiles'] != null
                  ? jsonDecode(post['mediaFiles'] as String)
                  : [],
            })
        .toList();
  }

  // Remove pending post by caption
  Future<void> removePendingPost(String caption) async {
    final db = await database;
    await db
        .delete('pending_posts', where: 'caption = ?', whereArgs: [caption]);
  }

  // Clear all pending posts
  Future<void> clearPendingPosts() async {
    final db = await database;
    await db.delete('pending_edit_posts');
  }

  Future<void> saveEditPendingPost(Map<String, dynamic> post) async {
    final db = await database;
    await db.insert('pending_edit_posts', {
      'post_id': post['post_id'],
      'caption': post['caption'],
      'mediaFiles': post['mediaFiles'] != null
          ? jsonEncode(post['mediaFiles'])
          : jsonEncode([]), // Ensure valid JSON
    });
  }


  Future<List<Map<String, dynamic>>> getEditPendingPosts() async {
    final db = await database;
    final result = await db.query('pending_edit_posts');

    return result.map((post) {
      List<dynamic> mediaList = [];
      try {
        mediaList = jsonDecode(post['mediaFiles'] as String? ?? '[]');
      } catch (e) {
        mediaList = [];
      }
      return {
        'post_id': post['post_id'] as int? ?? 0,
        'caption': post['caption'] as String? ?? '',
        'mediaFiles': mediaList,
      };
    }).toList();
  }

  // Remove pending post by caption
  Future<void> removeEditPendingPost(String caption) async {
    final db = await database;
    await db.delete('pending_edit_posts',
        where: 'caption = ?', whereArgs: [caption]);
  }

  // Clear all pending posts
  Future<void> clearEditPendingPosts() async {
    final db = await database;
    await db.delete('pending_edit_posts');
  }
}
