import '../data/app_database.dart';

class CustomerService {
  Future<List<Map<String, Object?>>> search(String query) async {
    final db = await AppDatabase.instance.database;
    final normalized = '%${query.trim()}%';
    return db.query(
      'customers',
      where: 'name LIKE ? OR mobile LIKE ?',
      whereArgs: [normalized, normalized],
      orderBy: 'name ASC',
    );
  }

  Future<int> insert({
    required String name,
    required String mobile,
    String? email,
    String? address,
  }) async {
    final db = await AppDatabase.instance.database;
    final duplicate = await db.query(
      'customers',
      where: 'mobile = ?',
      whereArgs: [mobile.trim()],
      limit: 1,
    );
    if (duplicate.isNotEmpty) {
      throw ArgumentError('A customer with this mobile number already exists.');
    }
    final now = DateTime.now().toIso8601String();
    return db.insert('customers', {
      'name': name.trim(),
      'mobile': mobile.trim(),
      'email': email?.trim(),
      'address': address?.trim(),
      'created_at': now,
      'updated_at': now,
    });
  }

  Future<int> update(int id, Map<String, Object?> values) async {
    final db = await AppDatabase.instance.database;
    values['updated_at'] = DateTime.now().toIso8601String();
    return db.update('customers', values, where: 'id = ?', whereArgs: [id]);
  }
}
