import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

// LOGIC: Handle database operations
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper();

  static Database? _database;

  // LOGIC: Create or open the database
  Future<Database> initDatabase() async {
    String folder = await getDatabasesPath();
    String path = join(folder, 'goals.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE goals (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            subject TEXT,
            hours INTEGER,
            done INTEGER
          )
        ''');

        // LOGIC: Add three sample goals when the database is created
        await db.insert('goals', {
          'subject': 'Dart Programming',
          'hours': 3,
          'done': 0,
        });

        await db.insert('goals', {
          'subject': 'Database Systems',
          'hours': 2,
          'done': 0,
        });

        await db.insert('goals', {
          'subject': 'Mobile App Development',
          'hours': 4,
          'done': 0,
        });
      },
    );
  }

  // LOGIC: Get the database connection
  Future<Database> get database async {
    _database ??= await initDatabase();
    return _database!;
  }

  // LOGIC: Save a new goal
  Future<int> insertGoal(Map<String, dynamic> goal) async {
    final db = await database;

    return await db.insert('goals', {
      'subject': goal['subject'],
      'hours': goal['hours'],
      'done': goal['done'] == true ? 1 : 0,
    });
  }

  // LOGIC: Get all saved goals
  Future<List<Map<String, dynamic>>> getGoals() async {
    final db = await database;

    final results = await db.query('goals');

    List<Map<String, dynamic>> goals = [];

    for (var goal in results) {
      goals.add({
        'id': goal['id'],
        'subject': goal['subject'],
        'hours': goal['hours'],
        'done': goal['done'] == 1,
      });
    }

    return goals;
  }

  // LOGIC: Update a goal
  Future<int> updateGoal(int id, bool done) async {
    final db = await database;

    return await db.update(
      'goals',
      {'done': done ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // LOGIC: Delete a goal
  Future<int> deleteGoal(int id) async {
    final db = await database;

    return await db.delete('goals', where: 'id = ?', whereArgs: [id]);
  }
}
