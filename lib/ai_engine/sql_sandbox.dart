import 'package:drift/drift.dart';

class ReadOnlyClinicalSql {
  const ReadOnlyClinicalSql(this.database);

  final GeneratedDatabase database;
  static const _allowedTables = {
    'fhir_resources',
    'source_artifacts',
    'patient_profiles',
  };
  static final _tablePattern = RegExp(
    r'\bfrom\s+([a-z_]+)',
    caseSensitive: false,
  );

  Future<List<Map<String, Object?>>> query(String sql, String patientId) async {
    final statement = sql.trim();
    final projection = RegExp(
      r'^select\s+(.*?)\s+from\b',
      caseSensitive: false,
      dotAll: true,
    ).firstMatch(statement)?.group(1);
    if (!RegExp(r'^select\b', caseSensitive: false).hasMatch(statement) ||
        statement.contains(';') ||
        statement.contains('--') ||
        statement.contains('/*') ||
        RegExp(
          r'\b(join|union|intersect|except|attach|pragma)\b|\bfrom\s+[a-z_]+\s*,',
          caseSensitive: false,
        ).hasMatch(statement) ||
        projection == null ||
        (projection != '*' &&
            !RegExp(
              r'\bpatient_id\b',
              caseSensitive: false,
            ).hasMatch(projection))) {
      throw const FormatException(
        'Only one patient-scoped SELECT from an approved table is allowed.',
      );
    }
    final table = _tablePattern.firstMatch(statement)?.group(1)?.toLowerCase();
    if (table == null || !_allowedTables.contains(table)) {
      throw const FormatException(
        'The query uses a table outside the clinical read-only sandbox.',
      );
    }
    final rows = await database
        .customSelect(
          'SELECT * FROM ($statement) AS scoped WHERE scoped.patient_id = ?',
          variables: [Variable.withString(patientId)],
        )
        .get();
    return rows.map((row) => row.data).toList(growable: false);
  }
}
