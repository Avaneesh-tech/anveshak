import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:myapp/farm_data.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('farm_data.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE farm_data (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        imagePath TEXT NOT NULL,
        farmerId TEXT NOT NULL,
        batchId TEXT NOT NULL,
        latitude REAL NOT NULL,
        longitude REAL NOT NULL,
        timestamp TEXT NOT NULL,
        isSynced INTEGER NOT NULL
      )
    ''');
  }

  Future<void> insertFarmData(FarmData farmData) async {
    final db = await instance.database;
    await db.insert('farm_data', farmData.toMap());
  }

  Future<List<FarmData>> getUnsyncedFarmData() async {
    final db = await instance.database;
    final maps = await db.query(
      'farm_data',
      where: 'isSynced = ?',
      whereArgs: [0],
    );

    return List.generate(maps.length, (i) {
      return FarmData(
        id: maps[i]['id'] as int,
        imagePath: maps[i]['imagePath'] as String,
        farmerId: maps[i]['farmerId'] as String,
        batchId: maps[i]['batchId'] as String,
        latitude: maps[i]['latitude'] as double,
        longitude: maps[i]['longitude'] as double,
        timestamp: DateTime.parse(maps[i]['timestamp'] as String),
        isSynced: maps[i]['isSynced'] == 1,
      );
    });
  }

  Future<void> updateFarmData(FarmData farmData) async {
    final db = await instance.database;
    await db.update(
      'farm_data',
      farmData.toMap(),
      where: 'id = ?',
      whereArgs: [farmData.id],
    );
  }
}
