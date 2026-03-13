import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/attendance.dart';
import 'dart:developer' as developer;

/// Database service for managing attendance records
class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  static Database? _database;

  factory DatabaseService() {
    return _instance;
  }

  DatabaseService._internal();

  /// Table name
  static const String tableName = 'attendance_records';

  /// Column names
  static const String columnId = 'id';
  static const String columnPreviousTopic = 'previousTopic';
  static const String columnExpectedTopic = 'expectedTopic';
  static const String columnMood = 'mood';
  static const String columnLearnedToday = 'learnedToday';
  static const String columnFeedback = 'feedback';
  static const String columnLatitude = 'latitude';
  static const String columnLongitude = 'longitude';
  static const String columnQrCode = 'qrCode';
  static const String columnCheckInTime = 'checkInTime';
  static const String columnFinishTime = 'finishTime';

  /// Get or initialize database
  Future<Database> get database async {
    _database ??= await _initializeDatabase();
    return _database!;
  }

  /// Initialize database
  Future<Database> _initializeDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'smart_class_checkin.db');

    developer.log('Database path: $path');

    return openDatabase(
      path,
      version: 1,
      onCreate: _createTables,
    );
  }

  /// Create database tables
  Future<void> _createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableName(
        $columnId TEXT PRIMARY KEY,
        $columnPreviousTopic TEXT NOT NULL,
        $columnExpectedTopic TEXT NOT NULL,
        $columnMood INTEGER NOT NULL,
        $columnLearnedToday TEXT NOT NULL,
        $columnFeedback TEXT NOT NULL,
        $columnLatitude REAL NOT NULL,
        $columnLongitude REAL NOT NULL,
        $columnQrCode TEXT NOT NULL,
        $columnCheckInTime TEXT NOT NULL,
        $columnFinishTime TEXT NOT NULL
      )
    ''');

    developer.log('Database table created: $tableName');
  }

  /// Insert a new attendance record
  Future<bool> insertRecord(AttendanceRecord record) async {
    try {
      final db = await database;

      await db.insert(
        tableName,
        {
          columnId: record.id,
          columnPreviousTopic: record.previousTopic,
          columnExpectedTopic: record.expectedTopic,
          columnMood: record.mood,
          columnLearnedToday: record.learnedToday,
          columnFeedback: record.feedback,
          columnLatitude: record.latitude,
          columnLongitude: record.longitude,
          columnQrCode: record.qrCode,
          columnCheckInTime: record.checkInTime.toIso8601String(),
          columnFinishTime: record.finishTime.toIso8601String(),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      developer.log('Record inserted: ${record.id}');
      return true;
    } catch (e) {
      developer.log('Error inserting record: $e');
      return false;
    }
  }

  /// Get all attendance records
  Future<List<AttendanceRecord>> getAllRecords() async {
    try {
      final db = await database;
      final List<Map<String, dynamic>> maps = await db.query(tableName);

      if (maps.isEmpty) {
        developer.log('No records found in database');
        return [];
      }

      final records = maps
          .map((map) => AttendanceRecord(
                id: map[columnId] as String,
                previousTopic: map[columnPreviousTopic] as String,
                expectedTopic: map[columnExpectedTopic] as String,
                mood: map[columnMood] as int,
                learnedToday: map[columnLearnedToday] as String,
                feedback: map[columnFeedback] as String,
                latitude: map[columnLatitude] as double,
                longitude: map[columnLongitude] as double,
                qrCode: map[columnQrCode] as String,
                checkInTime: DateTime.parse(map[columnCheckInTime] as String),
                finishTime: DateTime.parse(map[columnFinishTime] as String),
              ))
          .toList();

      developer.log('Retrieved ${records.length} records from database');
      return records;
    } catch (e) {
      developer.log('Error retrieving records: $e');
      return [];
    }
  }

  /// Get record by ID
  Future<AttendanceRecord?> getRecordById(String id) async {
    try {
      final db = await database;
      final List<Map<String, dynamic>> maps = await db.query(
        tableName,
        where: '$columnId = ?',
        whereArgs: [id],
      );

      if (maps.isEmpty) {
        developer.log('Record not found: $id');
        return null;
      }

      final map = maps.first;
      return AttendanceRecord(
        id: map[columnId] as String,
        previousTopic: map[columnPreviousTopic] as String,
        expectedTopic: map[columnExpectedTopic] as String,
        mood: map[columnMood] as int,
        learnedToday: map[columnLearnedToday] as String,
        feedback: map[columnFeedback] as String,
        latitude: map[columnLatitude] as double,
        longitude: map[columnLongitude] as double,
        qrCode: map[columnQrCode] as String,
        checkInTime: DateTime.parse(map[columnCheckInTime] as String),
        finishTime: DateTime.parse(map[columnFinishTime] as String),
      );
    } catch (e) {
      developer.log('Error retrieving record: $e');
      return null;
    }
  }

  /// Delete a record by ID
  Future<bool> deleteRecord(String id) async {
    try {
      final db = await database;
      final result = await db.delete(
        tableName,
        where: '$columnId = ?',
        whereArgs: [id],
      );

      developer.log('Record deleted: $id (affected rows: $result)');
      return result > 0;
    } catch (e) {
      developer.log('Error deleting record: $e');
      return false;
    }
  }

  /// Get record count
  Future<int> getRecordCount() async {
    try {
      final db = await database;
      final result = await db.rawQuery('SELECT COUNT(*) as count FROM $tableName');
      final count = Sqflite.firstIntValue(result) ?? 0;

      developer.log('Total records: $count');
      return count;
    } catch (e) {
      developer.log('Error getting record count: $e');
      return 0;
    }
  }

  /// Clear all records
  Future<bool> clearAllRecords() async {
    try {
      final db = await database;
      await db.delete(tableName);

      developer.log('All records cleared from $tableName');
      return true;
    } catch (e) {
      developer.log('Error clearing records: $e');
      return false;
    }
  }

  /// Close database
  Future<void> closeDatabase() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
      developer.log('Database closed');
    }
  }
}
