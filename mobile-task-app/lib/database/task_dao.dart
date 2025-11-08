import 'package:sqflite/sqflite.dart';
import '../models/task.dart';

class TaskDao {
  final Database db;

  TaskDao(this.db);

  Future<int> insert(Task task) async {
    return await db.insert('tasks', task.toMap());
  }

  Future<List<Task>> getAll() async {
    final List<Map<String, dynamic>> maps = await db.query('tasks');
    return List.generate(maps.length, (i) => Task.fromMap(maps[i]));
  }

  Future<void> update(Task task) async {
    await db.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<void> delete(int id) async {
    await db.delete(
      'tasks',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<Task>> search(String query) async {
    final List<Map<String, dynamic>> maps = await db.query(
      'tasks',
      where: 'title LIKE ? OR category LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
    );
    return List.generate(maps.length, (i) => Task.fromMap(maps[i]));
  }
}