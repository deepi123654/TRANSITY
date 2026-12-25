import 'dart:async';

import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();
  static Database? _database;

  Future<Database> get database async {
    _database ??= await _open();
    return _database!;
  }

  Future<Database> _open() async {
    final directory = await getDatabasesPath();
    return openDatabase(
      '$directory/transity.db',
      version: 2,
      onConfigure: (db) async => db.execute('PRAGMA foreign_keys = ON'),
      onCreate: (db, _) async {
        await _createSchema(db);
        await _seed(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) await _createClaimsAndIndexes(db);
      },
    );
  }

  Future<void> _createSchema(Database db) async {
    await db.execute('''
      CREATE TABLE customers (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        mobile TEXT NOT NULL UNIQUE,
        email TEXT,
        address TEXT,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE warranty_policies (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        duration_days INTEGER NOT NULL,
        is_default INTEGER NOT NULL DEFAULT 0
      )
    ''');
    await db.execute('''
      CREATE TABLE repairs (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        job_card TEXT NOT NULL UNIQUE,
        customer_id INTEGER NOT NULL,
        device_type TEXT NOT NULL,
        brand TEXT,
        model TEXT,
        serial_number TEXT,
        fault_description TEXT NOT NULL,
        status TEXT NOT NULL,
        charges REAL NOT NULL DEFAULT 0,
        received_at TEXT NOT NULL,
        warranty_start TEXT,
        warranty_end TEXT,
        notes TEXT,
        FOREIGN KEY(customer_id) REFERENCES customers(id) ON DELETE RESTRICT
      )
    ''');
    await db.execute('''
      CREATE TABLE repair_history (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        repair_id INTEGER NOT NULL,
        status TEXT NOT NULL,
        note TEXT,
        changed_at TEXT NOT NULL,
        FOREIGN KEY(repair_id) REFERENCES repairs(id) ON DELETE CASCADE
      )
    ''');
    await db.execute('''
      CREATE TABLE claims (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        repair_id INTEGER NOT NULL,
        reason TEXT NOT NULL,
        status TEXT NOT NULL,
        decision_note TEXT,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY(repair_id) REFERENCES repairs(id) ON DELETE RESTRICT
      )
    ''');
    await db.execute('CREATE INDEX idx_customers_mobile ON customers(mobile)');
    await db.execute('CREATE INDEX idx_repairs_customer ON repairs(customer_id)');
    await db.execute('CREATE INDEX idx_repairs_job_card ON repairs(job_card)');
    await db.execute('CREATE INDEX idx_claims_repair ON claims(repair_id)');
  }

  Future<void> _createClaimsAndIndexes(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS claims (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        repair_id INTEGER NOT NULL,
        reason TEXT NOT NULL,
        status TEXT NOT NULL,
        decision_note TEXT,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY(repair_id) REFERENCES repairs(id) ON DELETE RESTRICT
      )
    ''');
  }

  Future<void> _seed(Database db) async {
    await db.insert('warranty_policies', {
      'name': 'Standard',
      'duration_days': 30,
      'is_default': 1,
    });
  }
}
