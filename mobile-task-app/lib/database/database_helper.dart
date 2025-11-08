import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as path;
import '../models/task.dart';
import 'task_dao.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();

  factory DatabaseHelper() => _instance;

  late Database _db;

  Future<Database> get database async {
    if (_db != null) return _db;
    _db = await _initDB();
    return _db;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final pathToDb = path.join(dbPath, 'tasks.db');

    return await openDatabase(
      pathToDb,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE tasks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT,
        dueDate TEXT NOT NULL,
        category TEXT NOT NULL
      )
    ''');
  }

  Future<TaskDao> get taskDao async {
    final db = await database;
    return TaskDao(db);
  }
}