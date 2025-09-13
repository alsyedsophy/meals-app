import 'package:meals_app/featiers/home/data/meal_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';

class DBHelper {
  static final DBHelper instance = DBHelper();
  Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await initDBStorage(dbName: 'meals');
    return _database!;
  }

  Future<Database> initDBStorage({required String dbName}) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, dbName);
    // await deleteDatabase(path);
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) => onDBCreat(db),
    );
  }

  Future onDBCreat(Database db) async {
    await db.execute('''CREATE TABLE meals(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      description TEXT NOT NULL,
      image TEXT NOT NULL,
      rate REAL,
      time TEXT
      )''');
  }

  Future<int> insertMeal(MealModel meal) async {
    final db = await database;
    return db.insert('meals', meal.toMap());
  }

  Future<List<MealModel>> getMeals() async {
    final db = await database;
    final List<Map<String, dynamic>> mealsjson = await db.query('meals');
    final List<MealModel> meals = mealsjson
        .map((mealjson) => MealModel.fromMap(mealjson))
        .toList();
    return meals;
  }

  // Future updateMeal(MealModel mealUpdate) async {
  //   final db = await database;
  //   return db.update('meals', mealUpdate.toMap(), where: "id = ?", whereArgs: mealUpdate.id)
  // }
}
