import 'package:flashcard/models/QA_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBhelper{
  static final DBhelper instance = DBhelper._();
  DBhelper._();
  static Database? _db;

  Future<Database> get database  async{
    if(_db != null){
      return _db!;
    }
    else{
      _db = await _initDB();
      return _db!;
    }
  }

  Future<Database> _initDB() async{
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'qa.db');
    return openDatabase(
      path,
    version: 1,
      onCreate: (db, version) async{
        await db.execute('''
        CREATE TABLE qa(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        question TEXT NOT NULL,
        answer TEXT NOT NULL
        )
        ''');
      }
    );
  }
  Future<int> insertQA(QA qa)async{
    final db = await instance.database;
    return await db.insert('qa', qa.toMap());
  }

  Future<List<QA>> getAllQA()async{
    final db = await instance.database;
    final result = await db.query('qa',orderBy: "id DESC" );
    return result.map((map) => QA.fromMap(map)).toList();
  }

  Future<int> updateQA(QA qa)async{
    final db = await instance.database;
    return await db.update('qa', qa.toMap(), where: 'id = ?', whereArgs: [qa.id]);
  }

  Future<int> deleteQA(int id)async{
    final db = await instance.database;
    return await db.delete('qa', where: 'id = ?', whereArgs: [id]);
  }



}