import 'package:drift/drift.dart';
import 'package:mark_diet_app/data/database/app_database.dart';
import 'package:mark_diet_app/data/models/diet_escape_db.dart';

part 'escape_dao.g.dart';

// DAO for the DietEscape table
@DriftAccessor(tables: [DietEscapeDb])
class EscapeDao extends DatabaseAccessor<AppDatabase> with _$EscapeDaoMixin {
  EscapeDao(super.db);

  // Insert a new escape to the record
  Future<int> insertEscape(DietEscapeDbCompanion escape) {
    return into(dietEscapeDb).insert(escape);
  }

  // Get all escapes from the record
  Future<List<DietEscapeDbData>> getAllEscapes() {
    return select(dietEscapeDb).get();
  }

  // Delete an escape from the record
  Future<int> deleteEscape(int id) {
    return (delete(dietEscapeDb)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<DietEscapeDbData?> getEscapeById(int id) {
    return (select(dietEscapeDb)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  Future<bool> updateEscape(DietEscapeDbData escape) {
    return update(dietEscapeDb).replace(escape);
  }
}