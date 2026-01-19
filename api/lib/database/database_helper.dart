import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/todo.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('todos.db');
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
    await db.execute('''
      CREATE TABLE todos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        isDone INTEGER NOT NULL,
        dueDate TEXT
      )
    ''');
  }

  // CREATE - เพิ่มรายการใหม่
  Future<int> create(Todo todo) async {
    final db = await database;
    return await db.insert('todos', todo.toMap());
  }

  // READ - อ่านทั้งหมด (เรียงจากใหม่ไปเก่า)
  Future<List<Todo>> readAll() async {
    final db = await database;
    final result = await db.query(
      'todos',
      orderBy: 'id DESC', // เรียงจากใหม่ไปเก่า
    );
    return result.map((map) => Todo.fromMap(map)).toList();
  }

  // READ - อ่านรายการเดียว
  Future<Todo?> readOne(int id) async {
    final db = await database;
    final maps = await db.query(
      'todos',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return Todo.fromMap(maps.first);
    }
    return null;
  }

  // UPDATE - แก้ไขรายการ
  Future<int> update(Todo todo) async {
    final db = await database;
    return await db.update(
      'todos',
      todo.toMap(),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }

  // DELETE - ลบรายการ
  Future<int> delete(int id) async {
    final db = await database;
    return await db.delete(
      'todos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ลบทั้งหมด (ถ้าต้องการ)
  Future<int> deleteAll() async {
    final db = await database;
    return await db.delete('todos');
  }

  // ปิด database
  Future close() async {
    final db = await database;
    db.close();
  }
}