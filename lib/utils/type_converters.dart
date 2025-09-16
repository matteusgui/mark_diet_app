import 'package:drift/drift.dart';
import 'package:mark_diet_app/utils/enums.dart';

class EscapeTypeConverter extends TypeConverter<EscapeType, String> {
  const EscapeTypeConverter();

  @override
  EscapeType fromSql(String fromDb) {
    return EscapeType.values.firstWhere((e) => e.name == fromDb);
  }

  @override
  String toSql(EscapeType value) {
    return value.name;
  }
}