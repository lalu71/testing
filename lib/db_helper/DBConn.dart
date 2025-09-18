import 'dart:io';
import 'package:path/path.dart' as dbPath;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import '../Modals/add_asp.dart';
import '../Modals/add_family.dart';
import '../Modals/add_remark.dart';

class DBConn {
  static final DBConn instance = DBConn._privateConstructor();
  static Database? _database;

  static const String _dbName = "laljee_test.db";
  static const int _dbVersion = 1;

  DBConn._privateConstructor();

  Future<Database> get database async {
    if (_database != null) return _database!;

    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = dbPath.join(documentsDirectory.path, _dbName);

    _database = await openDatabase(path, version: _dbVersion, onCreate: _onCreate,);
    return _database!;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(AddFamily.createTable);
    await db.execute(AddAsp.createTable);
    await db.execute(AddRmk.createTable);
  }

  // Insert Opration
  Future<int> insertData(Map<String, dynamic> mapList, String table) async {
    Database db = await database;
    return await db.insert(table, mapList);
    // return res;
  }

  // Select Opration
  Future<List<T>> SelectData<T>(String query, T Function(Map<String, dynamic>) fromMap) async {
    final db = await database;
    final result = await db.rawQuery(query);
    return result.map((map) => fromMap(map)).toList();
  }

  // delete/update
  Future<int> RunQuery(String query) async {
    final db = await database;
    return await db.rawUpdate(query);
  }

  // truncate table
  Future<void> truncateTable(String table) async {
    final db = await instance.database;
    await db.delete(table);
    await db.execute("VACUUM");
  }

}
