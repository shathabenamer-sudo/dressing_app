import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static Database? _database;
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await initDatabase();
    return _database!;
  }

  Future<List<Map<String, dynamic>>> getAllClothes() async {
    final db = await database;

    return await db.query('clothes');
  }

  Future<Database> initDatabase() async {
    String path = join(await getDatabasesPath(), 'clothes.db');
    return await openDatabase(
      path,
      version: 3,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE clothes(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          category TEXT,
          imagePath TEXT,
          color TEXT,
          style TEXT,
          season TEXT
        )
      ''');
        await db.execute('''
       CREATE TABLE outfits(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          style TEXT,
          season TEXT,
          occasion TEXT,
          createdAt TEXT
        )''');

        await db.execute('''
      CREATE TABLE outfit_items(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        outfitId INTEGER NOT NULL,
        clothingId INTEGER NOT NULL,
        FOREIGN KEY(outfitId)
          REFERENCES outfits(id)
          ON DELETE CASCADE,
        FOREIGN KEY(clothingId)
          REFERENCES clothes(id)
          ON DELETE CASCADE
  )
''');
      },
      onUpgrade: ((db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('''
            Create Table outfits(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              style TEXT,
              season TEXT,
              occasion TEXT,
              createdAt TEXT
            ) 
          ''');
          await db.execute('''
            Create Table outfit_items(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              outfitId INTEGER,
              clothingId  INTEGER
             
            )
          ''');
        }
        if (oldVersion < 3) {
          await db.execute('DROP TABLE outfit_items');
          await db.execute('''
    CREATE TABLE outfit_items(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      outfitId INTEGER NOT NULL,
      clothingId INTEGER NOT NULL,
      FOREIGN KEY(outfitId)
        REFERENCES outfits(id)
        ON DELETE CASCADE,
      FOREIGN KEY(clothingId)
        REFERENCES clothes(id)
        ON DELETE CASCADE
    )
  ''');
        }
      }),
    );
  }
}

final dbhelper = DatabaseHelper();
