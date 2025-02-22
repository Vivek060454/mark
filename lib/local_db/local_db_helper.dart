import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:get/get.dart';
import 'package:mark_app/helper/internet_helper_realtime_controller.dart';
import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:mark_app/model/outlet_model.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:http/http.dart' as http;

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('konverge_app.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    try {
      final dbPath = await getDatabasesPath();
      final path = join(dbPath, fileName);

      return await openDatabase(path, version: 8, onCreate: _createDB, onUpgrade: _upgradeDB);
    } catch (e, st) {
      log('Error initializing database: $e $st');
      AppSnackBar.showSnackBar(
        message: e.toString(),
        title: AppString().errorWord,
      );
      throw Exception('Error initializing database: $e');
    }
  }

  Future _createDB(Database db, int version) async {
    try {
      const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
      const textType = 'TEXT NOT NULL';
      const boolType = 'INTEGER NOT NULL';

      await db.execute('''
        CREATE TABLE json_data (
          id $idType,
          data $textType
        )
      ''');
      await db.execute('''
        CREATE TABLE outlets (
          id $idType,
          outletName $textType,
          channelName $textType,
          channelId $textType,
          createdAt $textType,
          orderId TEXT,
          ml1Que TEXT,
          ml1Ans TEXT,
          ml1Img TEXT,
          ml1Before TEXT,
          ml2Que TEXT,
          ml2Ans TEXT,
          ml2Img TEXT,
          ml2Before TEXT,
          ml3Que TEXT,
          ml3Ans TEXT,
          ml3Img TEXT,
          ml3Before TEXT,
          ml4Que TEXT,
          ml4Ans TEXT,
          ml4Img TEXT,
          ml4Before TEXT,
          ml5Que TEXT,
          ml5Ans TEXT,
          ml5Img TEXT,
          ml5Before TEXT,
          ml6Que TEXT,
          ml6Ans TEXT,
          ml6Img TEXT,
          ml6Before TEXT,
          ml7Que TEXT,
          ml7Ans TEXT,
          ml7Img TEXT,
          ml7Before TEXT,
          ml8Que TEXT,
          ml8Ans TEXT,
          ml8Img TEXT,
          ml8Before TEXT,
          ml9Que TEXT,
          ml9Ans TEXT,
          ml9Img TEXT,
          ml9Before TEXT,
          ml10Que TEXT,
          ml10Ans TEXT,
          ml10Img TEXT,
          ml10Before TEXT,
          ml11Que TEXT,
          ml11Ans TEXT,
          ml11Img TEXT,
          ml11Before TEXT,
          ml12Que TEXT,
          ml12Ans TEXT,
          ml12Img TEXT,
          ml12Before TEXT,
          ml13Que TEXT,
          ml13Ans TEXT,
          ml13Img TEXT,
          ml13Before TEXT,
          ml14Que TEXT,
          ml14Ans TEXT,
          ml14Img TEXT,
          ml14Before TEXT,
          ml15Que TEXT,
          ml15Ans TEXT,
          ml15Img TEXT,
          ml15Before TEXT,      
          ml16Que TEXT,
          ml16Ans TEXT,
          ml16Img TEXT,
          ml16Before TEXT,
          ml17Que TEXT,
          ml17Ans TEXT,
          ml17Img TEXT,
          ml17Before TEXT,
          ml18Que TEXT,
          ml18Ans TEXT,
          ml18Img TEXT,
          ml18Before TEXT,
          ml19Que TEXT,
          ml19Ans TEXT,
          ml19Img TEXT,
          ml19Before TEXT,
          ml20Que TEXT,
          ml20Ans TEXT,
          ml20Img TEXT,
          ml20Before TEXT,
          ml21Que TEXT,
          ml21Ans TEXT,
          ml21Img TEXT,
          ml21Before TEXT,
          ml22Que TEXT,
          ml22Ans TEXT,
          ml22Img TEXT,
          ml22Before TEXT,
          ml23Que TEXT,
          ml23Ans TEXT,
          ml23Img TEXT,
          ml23Before TEXT,
          ml24Que TEXT,
          ml24Ans TEXT,
          ml24Img TEXT,
          ml24Before TEXT,
          ml25Que TEXT,
          ml25Ans TEXT,
          ml25Img TEXT,
          ml25Before TEXT,
          userId TEXT,
          isSynced $boolType
        )
      ''');
      await db.execute('''
        CREATE TABLE language_data (
          id $idType,
          data $textType
        )
      ''');
    } catch (e, st) {
      log('Error creating database table:$e $st');
      AppSnackBar.showSnackBar(
        message: e.toString(),
        title: AppString().errorWord,
      );
      throw Exception('Error creating database table: $e');
    }
  }

  Future<void> _upgradeDB(Database db, int oldVersion, int newVersion) async {
    try {
      const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
      const textType = 'TEXT NOT NULL';
      const boolType = 'INTEGER NOT NULL';
      if (oldVersion < 8) {
        // If upgrading from version <5, add the new table
        await db.execute('''
        CREATE TABLE IF NOT EXISTS language_data (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          data TEXT NOT NULL
        )
      ''');
      }
      if (oldVersion < 8) {
        // Drop the existing outlets table
        await db.execute('DROP TABLE IF EXISTS outlets');

        // Recreate the outlets table with the new structure
        await db.execute('''
      CREATE TABLE outlets (
          id $idType,
          outletName $textType,
          channelName $textType,
          channelId $textType,
          createdAt $textType,
          orderId TEXT,
          ml1Que TEXT,
          ml1Ans TEXT,
          ml1Img TEXT,
          ml1Before TEXT,
          ml2Que TEXT,
          ml2Ans TEXT,
          ml2Img TEXT,
          ml2Before TEXT,
          ml3Que TEXT,
          ml3Ans TEXT,
          ml3Img TEXT,
          ml3Before TEXT,
          ml4Que TEXT,
          ml4Ans TEXT,
          ml4Img TEXT,
          ml4Before TEXT,
          ml5Que TEXT,
          ml5Ans TEXT,
          ml5Img TEXT,
          ml5Before TEXT,
          ml6Que TEXT,
          ml6Ans TEXT,
          ml6Img TEXT,
          ml6Before TEXT,
          ml7Que TEXT,
          ml7Ans TEXT,
          ml7Img TEXT,
          ml7Before TEXT,
          ml8Que TEXT,
          ml8Ans TEXT,
          ml8Img TEXT,
          ml8Before TEXT,
          ml9Que TEXT,
          ml9Ans TEXT,
          ml9Img TEXT,
          ml9Before TEXT,
          ml10Que TEXT,
          ml10Ans TEXT,
          ml10Img TEXT,
          ml10Before TEXT,
          ml11Que TEXT,
          ml11Ans TEXT,
          ml11Img TEXT,
          ml11Before TEXT,
          ml12Que TEXT,
          ml12Ans TEXT,
          ml12Img TEXT,
          ml12Before TEXT,
          ml13Que TEXT,
          ml13Ans TEXT,
          ml13Img TEXT,
          ml13Before TEXT,
          ml14Que TEXT,
          ml14Ans TEXT,
          ml14Img TEXT,
          ml14Before TEXT,
          ml15Que TEXT,
          ml15Ans TEXT,
          ml15Img TEXT,
          ml15Before TEXT,      
          ml16Que TEXT,
          ml16Ans TEXT,
          ml16Img TEXT,
          ml16Before TEXT,
          ml17Que TEXT,
          ml17Ans TEXT,
          ml17Img TEXT,
          ml17Before TEXT,
          ml18Que TEXT,
          ml18Ans TEXT,
          ml18Img TEXT,
          ml18Before TEXT,
          ml19Que TEXT,
          ml19Ans TEXT,
          ml19Img TEXT,
          ml19Before TEXT,
          ml20Que TEXT,
          ml20Ans TEXT,
          ml20Img TEXT,
          ml20Before TEXT,
          ml21Que TEXT,
          ml21Ans TEXT,
          ml21Img TEXT,
          ml21Before TEXT,
          ml22Que TEXT,
          ml22Ans TEXT,
          ml22Img TEXT,
          ml22Before TEXT,
          ml23Que TEXT,
          ml23Ans TEXT,
          ml23Img TEXT,
          ml23Before TEXT,
          ml24Que TEXT,
          ml24Ans TEXT,
          ml24Img TEXT,
          ml24Before TEXT,
          ml25Que TEXT,
          ml25Ans TEXT,
          ml25Img TEXT,
          ml25Before TEXT,
          userId TEXT,
          isSynced $boolType
        )
      ''');
      }

      log('Database upgraded from version $oldVersion to $newVersion');
    } catch (e, st) {
      log('Error upgrading database: $e $st');
      throw Exception('Database upgrade failed: $e');
    }
  }

  Future<int> insertOutlet(Outlet outlet) async {
    try {
      final NetworkController networkController = Get.find();

      final db = await instance.database;
      int data = await db.insert('outlets', outlet.toMap());
      if (networkController.isConnected.value == false) {
        AppSnackBar.showSnackBar(
          title: AppString().success,
          message: AppString().formSubmittedSuccessfully,
          backgroundColor: AppColors.successColour,
        );
      }
      return data;
    } catch (e, st) {
      AppSnackBar.showSnackBar(
        title: 'Error',
        message: 'Error inserting outlet: $e',
      );
      log('Error inserting outlet: $e $st');
      AppSnackBar.showSnackBar(
        message: e.toString(),
        title: AppString().errorWord,
      );
      throw Exception('Error inserting outlet: $e');
    }
  }

  Future<List<Outlet>> fetchOutlets() async {
    try {
      final db = await instance.database;
      final maps = await db.query('outlets', orderBy: 'createdAt ASC');

      print('maps  --- $maps');
      return maps.map((map) => Outlet.fromMap(map)).toList();
    } catch (e, st) {
      log('Error fetching outlets: $e $st');
      AppSnackBar.showSnackBar(
        message: e.toString(),
        title: AppString().errorWord,
      );
      throw Exception('Error fetching outlets: $e');
    }
  }

  Future<int> updateOutlet(int id, int isSynced) async {
    try {
      final db = await instance.database;
      return await db.update(
        'outlets',
        {'isSynced': isSynced},
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e, st) {
      log('Error updating outlet: $e $st');
      AppSnackBar.showSnackBar(
        message: e.toString(),
        title: AppString().errorWord,
      );
      throw Exception('Error updating outlet: $e');
    }
  }

  Future<int> deleteOutlet(int id) async {
    try {
      final db = await instance.database;
      return await db.delete(
        'outlets',
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e, st) {
      log('Error deleting outlet: $e $st');
      AppSnackBar.showSnackBar(
        message: e.toString(),
        title: AppString().errorWord,
      );
      throw Exception('Error deleting outlet: $e');
    }
  }

  Future<int> deleteOutletDatabase() async {
    try {
      final db = await instance.database;
      return await db.delete('outlets');
    } catch (e, st) {
      log('Error deleteOutletDatabase outlet: $e $st');
      AppSnackBar.showSnackBar(
        message: e.toString(),
        title: AppString().errorWord,
      );
      throw Exception('Error deleting outlet: $e');
    }
  }

  /// ---------------------------------------------------------
  /// Function to store channel data and replace image URLs with local paths
  Future<void> insertJsonData(Map<String, dynamic> jsonData) async {
    try {
      // Loop through all channels and their milestones to download images
      for (var channel in jsonData['data']) {
        // Download images in the channel if they exist
        if (channel['milestones'] != null && channel['milestones'] != []) {
          for (var milestone in channel['milestones']) {
            if (milestone['image'] != null) {
              String imageUrl = milestone['image'];
              if((imageUrl ?? '').isNotEmpty) {
                String localImagePath = await _saveImageLocally(imageUrl);
                milestone['image'] = localImagePath;
              } else {
                milestone['image'] = '';
              }
            }
            if (milestone['cover_image'] != null) {
              String imageUrl = milestone['cover_image'];
              if((imageUrl ?? '').isNotEmpty) {
                String localImagePath = await _saveImageLocally(imageUrl);
                milestone['cover_image'] = localImagePath;
              } else {
                milestone['cover_image'] = '';
              }
            }
          }
        }
      }

      // Store the updated JSON in the database
      final db = await instance.database;
      String updatedJson = jsonEncode(jsonData);
      log('updatedJson -- $updatedJson');
      await db.delete('json_data');
      await db.insert(
        'json_data',
        {'data': updatedJson},
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      // AppSnackBar.showSnackBar(
      //   title: 'Success',
      //   message: 'JSON data inserted successfully',
      //   backgroundColor: AppColors.successColour,
      // );
    } catch (e, st) {
      log('Error inserting JSON data: $e $st');
      AppSnackBar.showSnackBar(
        title: AppString().errorWord,
        message: '${AppString().errorWhileInsertingJSONData} $e',
      );
      throw Exception('Error inserting JSON data: $e');
    }
  }

  Future<Map<String, dynamic>?> fetchJsonData() async {
    try {
      final db = await instance.database;
      final result = await db.query('json_data', limit: 1);

      if (result.isNotEmpty) {
        String jsonString = result.first['data'] as String;

        return jsonDecode(jsonString);
      } else {
        return null;
      }
    } catch (e, st) {
      log('Error fetching JSON data: $e $st');
      AppSnackBar.showSnackBar(
        message: e.toString(),
        title: AppString().errorWord,
      );
      throw Exception('Error fetching JSON data: $e');
    }
  }

  Future<String> _saveImageLocally(String imageUrl) async {
    try {
      final response = await http.get(Uri.parse(imageUrl));
      if (response.statusCode == 200) {
        final bytes = response.bodyBytes;
        var dir;
        if (Platform.isAndroid) {
          dir = await getExternalStorageDirectory();
        } else if (Platform.isIOS) {
          dir = await getLibraryDirectory();
        }
        final fileName = basename(imageUrl);
        final file = File('${dir.path}/$fileName');
        await file.writeAsBytes(bytes);
        return file.path; // return local file path
      } else {
        return '';
        throw Exception('Failed to download image');
      }
    } catch (e, st) {
      log('Error _saveImageLocally : $e $st');
      return '';
      throw Exception('Error downloading image: $e');
    }
  }

  /// ---------------------------------------------------------
  /// Function to store language translations
  Future<void> insertLanguageData(Map<String, dynamic> jsonData) async {
    try {
      log('jsonData -- $jsonData');
      final db = await instance.database;
      await db.delete('language_data');
      String updatedJson = jsonEncode(jsonData);

      await db.insert(
        'language_data',
        {'data': updatedJson},
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      // AppSnackBar.showSnackBar(
      //   title: 'Success',
      //   message: 'JSON data inserted successfully',
      //   backgroundColor: AppColors.successColour,
      // );
    } catch (e, st) {
      log('Error insertLanguageData JSON data: $e $st');
      AppSnackBar.showSnackBar(
        title: AppString().errorWord,
        message: '${AppString().errorWhileInsertingJSONData} $e',
      );
      throw Exception('Error inserting JSON data: $e');
    }
  }

  Future<Map<String, dynamic>?> fetchLanguageData() async {
    try {
      final db = await instance.database;
      final result = await db.query('language_data', limit: 1);

      if (result.isNotEmpty) {
        String jsonString = result.first['data'] as String;

        return jsonDecode(jsonString);
      } else {
        return null;
      }
    } catch (e, st) {
      log('Error insertLanguageData JSON data: $e $st');
      AppSnackBar.showSnackBar(
        message: e.toString(),
        title: AppString().errorWord,
      );
      throw Exception('Error insertLanguageData JSON data: $e');
    }
  }

  Future<int> deleteLanguageDatabase() async {
    try {
      final db = await instance.database;
      return await db.delete('language_data');
    } catch (e, st) {
      log('Error deleteLanguageDatabase outlet: $e $st');
      AppSnackBar.showSnackBar(
        message: e.toString(),
        title: AppString().errorWord,
      );
      throw Exception('Error deleting deleteLanguageDatabase: $e');
    }
  }
}
