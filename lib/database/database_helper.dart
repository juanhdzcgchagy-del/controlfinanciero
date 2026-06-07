import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {

  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('controlfinanciero.db');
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

    // =========================
    // USUARIO
    // =========================
    await db.execute('''
      CREATE TABLE usuario(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        edad INTEGER NOT NULL,
        fecha_nacimiento TEXT NOT NULL
      )
    ''');

    // =========================
    // INGRESOS
    // =========================
    await db.execute('''
      CREATE TABLE ingresos(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        concepto TEXT NOT NULL,
        monto REAL NOT NULL
      )
    ''');

    // =========================
    // GASTOS
    // =========================
    await db.execute('''
      CREATE TABLE gastos(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        concepto TEXT NOT NULL,
        monto REAL NOT NULL
      )
    ''');

    // =========================
    // METAS
    // =========================
    await db.execute('''
      CREATE TABLE metas(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        objetivo REAL NOT NULL,
        ahorrado REAL NOT NULL
      )
    ''');
  }

  // =========================
  // INGRESOS
  // =========================

  Future<int> insertIngreso(Map<String, dynamic> row) async {
    final db = await database;
    return await db.insert('ingresos', row);
  }

  Future<List<Map<String, dynamic>>> getIngresos() async {
    final db = await database;
    return await db.query('ingresos');
  }

  Future<int> deleteIngreso(int id) async {
    final db = await database;
    return await db.delete(
      'ingresos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // =========================
  // GASTOS
  // =========================

  Future<int> insertGasto(Map<String, dynamic> row) async {
    final db = await database;
    return await db.insert('gastos', row);
  }

  Future<List<Map<String, dynamic>>> getGastos() async {
    final db = await database;
    return await db.query('gastos');
  }

  Future<int> deleteGasto(int id) async {
    final db = await database;
    return await db.delete(
      'gastos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // =========================
  // METAS
  // =========================

  Future<int> insertMeta(Map<String, dynamic> row) async {
    final db = await database;
    return await db.insert('metas', row);
  }

  Future<List<Map<String, dynamic>>> getMetas() async {
    final db = await database;
    return await db.query('metas');
  }

  Future<int> updateMeta(Map<String, dynamic> row) async {
    final db = await database;

    return await db.update(
      'metas',
      row,
      where: 'id = ?',
      whereArgs: [row['id']],
    );
  }

  Future<int> deleteMeta(int id) async {
    final db = await database;

    return await db.delete(
      'metas',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // =========================
  // CLOSE DB
  // =========================

  Future close() async {
    final db = await database;
    db.close();
  }
}