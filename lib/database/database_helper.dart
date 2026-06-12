import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static Future<Database> database() async {
    final dbPath = await getDatabasesPath();

    return openDatabase(
      join(dbPath, 'report.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE reports(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        description TEXT,
        imagePath TEXT,
        latitude REAL,
        longitude REAL
        )
        ''');
      },
    );
  }
}