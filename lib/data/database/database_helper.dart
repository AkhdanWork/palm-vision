import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('palm_vision.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const realType = 'REAL NOT NULL';
    const textNullable = 'TEXT';

    await db.execute('''
CREATE TABLE analysis_history (
  id $idType,
  image_path $textType,
  heatmap_path $textType,
  prediction $textType,
  confidence $realType,
  gemini_explanation $textNullable,
  created_at $textType
)
''');
  }

  // --- CRUD Operations ---

  Future<int> insertHistory(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert('analysis_history', row);
  }

  Future<List<Map<String, dynamic>>> readAllHistory() async {
    final db = await instance.database;
    const orderBy = 'created_at DESC';
    return await db.query('analysis_history', orderBy: orderBy);
  }

  Future<Map<String, dynamic>?> readHistory(int id) async {
    final db = await instance.database;
    final maps = await db.query(
      'analysis_history',
      columns: ['id', 'image_path', 'heatmap_path', 'prediction', 'confidence', 'gemini_explanation', 'created_at'],
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return maps.first;
    } else {
      return null;
    }
  }

  Future<int> deleteHistory(int id) async {
    final db = await instance.database;
    return await db.delete(
      'analysis_history',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
