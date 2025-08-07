import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../../domain/entities/user.dart';


abstract class DatabaseService {
  Future<List<Map<String, dynamic>>>  signupAccount(Map<String, dynamic> accounts);
  Future<List<Map<String, dynamic>>> getAccounts();
  Future<List<Map<String, dynamic>>>  login(String username, String password);
}

class DatabaseServiceImpl implements DatabaseService {
  Database? _database;
  String get tableName => 'accounts';
  String get dbName => 'app.db';
  String get usernameOrEmailColumn => 'usernameOremail';
  String get passwordColumn => 'password';
  String get idColumn => 'id';
  
  static final DatabaseServiceImpl _instance = DatabaseServiceImpl._internal();
  factory DatabaseServiceImpl() {
    return _instance;
  }
  DatabaseServiceImpl._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;

    // Initialize DB
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'app.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE $tableName (
            $idColumn INTEGER PRIMARY KEY AUTOINCREMENT,
            $usernameOrEmailColumn TEXT NOT NULL,
            $passwordColumn TEXT NOT NULL
          )
        ''');
      },
    );
  }

  @override
Future<List<Map<String, dynamic>>> signupAccount(Map<String, dynamic> account) async {
  final db = await database;

  // Check if account already exists
  final res = await db.query(
    tableName,
    where: '$usernameOrEmailColumn = ?',
    whereArgs: [account[usernameOrEmailColumn]],
  );

  if (res.isNotEmpty) {
    throw Exception('Account already exists');
  }

  // Insert new account
  await db.insert(
    tableName,
    account,
    conflictAlgorithm: ConflictAlgorithm.replace,
  );

  // Return the newly inserted account (or all accounts, depending on use case)
  return [account]; // ✅ Just wrap in a list
}


  @override
  Future<List<Map<String, dynamic>>> getAccounts() async {
    final db = await database;
    return await db.query(tableName);
  }

  @override
Future<List<Map<String, dynamic>>> login(String username, String password) async {
  final db = await database;
  final result = await db.query(
    tableName,
    where: '$usernameOrEmailColumn = ? AND $passwordColumn = ?',
    whereArgs: [username, password],
  );

  if (result.isEmpty) {

      return [];

  } else {

    return result; // ✅ This is a List<Map<String, dynamic>>
  }
}

}
