import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:med_vault/ai_engine/sql_sandbox.dart';
import 'package:med_vault/data/vault_database.dart';

void main() {
  late VaultDatabase database;

  setUp(() async {
    database = VaultDatabase(NativeDatabase.memory());
    await database.ensureProfile();
  });

  tearDown(() async => database.close());

  test(
    'creates profile, saves note and indexes it for full-text search',
    () async {
      final profileId = await database.activePatientId();
      final first = await database.addNote('My Vitamin D result was 31 ng/mL');
      final results = await database.search('Vitamin D');
      expect(profileId, isNotEmpty);
      expect(first, isNotEmpty);
      expect(results, hasLength(1));
      expect(results.single['raw_extracted_text'], contains('31 ng/mL'));
      expect(await database.timeline(), hasLength(1));
    },
  );

  test('deduplicates normalized duplicate notes', () async {
    final first = await database.addNote('A1c 5.7 percent');
    final duplicate = await database.addNote('  A1C   5.7 PERCENT  ');
    expect(duplicate, first);
    expect(await database.timeline(), hasLength(1));
  });

  test(
    'SQL sandbox allows patient-scoped reads and rejects writes and unscoped results',
    () async {
      final id = await database.activePatientId();
      final sandbox = ReadOnlyClinicalSql(database);
      final rows = await sandbox.query('SELECT * FROM patient_profiles', id);
      expect(rows, hasLength(1));
      await expectLater(
        sandbox.query('DELETE FROM patient_profiles', id),
        throwsFormatException,
      );
      await expectLater(
        sandbox.query('SELECT full_name FROM patient_profiles', id),
        throwsFormatException,
      );
      expect(
        await database.select(database.patientProfiles).get(),
        hasLength(1),
      );
    },
  );
}
