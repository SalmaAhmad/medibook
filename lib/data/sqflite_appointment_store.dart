import 'package:sqflite/sqflite.dart';

import '../contract/services.dart';
import '../models/appointment.dart';

class SqfliteAppointmentStore implements AppointmentStore {
  SqfliteAppointmentStore({DatabaseFactory? factory, String? path})
    : _factory = factory ?? databaseFactory {
    _database = _open(path);
  }

  final DatabaseFactory _factory;
  late final Future<Database> _database;

  Future<Database> _open(String? path) async {
    final databasePath =
        path ??
        await (() async {
          final directory = await getDatabasesPath();
          return '$directory/medibook.db';
        })();

    return _factory.openDatabase(
      databasePath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE appointments (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              doctorId INTEGER NOT NULL,
              doctorName TEXT NOT NULL,
              patientName TEXT NOT NULL,
              phone TEXT NOT NULL,
              date TEXT NOT NULL,
              time TEXT NOT NULL,
              userEmail TEXT NOT NULL
            )
          ''');
        },
      ),
    );
  }

  @override
  Future<int> insert(Appointment appointment) async {
    final db = await _database;
    final values = appointment.toMap();
    values.remove('id');
    return db.insert(
      'appointments',
      values,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<List<Appointment>> getAll() async {
    final db = await _database;
    const newestFirst = bool.fromEnvironment('SORT_DESC', defaultValue: false);
    final rows = await db.query(
      'appointments',
      orderBy: newestFirst ? 'date DESC, time DESC' : 'date ASC, time ASC',
    );
    return rows
        .map((row) => Appointment.fromMap(Map<String, Object?>.from(row)))
        .toList();
  }

  @override
  Future<void> delete(int id) async {
    final db = await _database;
    await db.delete('appointments', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> close() async {
    final db = await _database;
    await db.close();
  }
}
