import 'package:drift/drift.dart';
import 'package:mark_diet_app/utils/type_converters.dart';
import 'package:mark_diet_app/utils/enums.dart';

class DietEscapeDb extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text().withLength(min: 1, max: 100)();

  DateTimeColumn get date => dateTime()();

  TextColumn get type => textEnum<EscapeType>().map(const EscapeTypeConverter())();
}