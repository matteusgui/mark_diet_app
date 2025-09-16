import 'package:mark_diet_app/data/utils/enums.dart';

class DietEscape {
  const DietEscape({
    required this.id,
    required this.reason,
    required this.date,
    required this.notes,
  });

  final int? id;
  final EscapeType reason;
  final DateTime date;
  final String? notes;
}