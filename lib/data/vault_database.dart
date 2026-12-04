import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/open.dart';
import 'package:sqlcipher_flutter_libs/sqlcipher_flutter_libs.dart';
import 'package:uuid/uuid.dart';

part 'vault_database.g.dart';

class PatientProfiles extends Table {
  TextColumn get patientId => text()();
  TextColumn get fullName => text()();
  DateTimeColumn get dateOfBirth => dateTime().nullable()();
  TextColumn get sex => text().nullable()();
  TextColumn get bloodGroup => text().nullable()();
  TextColumn get emergencyContact => text().nullable()();
  TextColumn get role => text().withDefault(const Constant('HEAD'))();
  TextColumn get fhirPatientJson => text().withDefault(const Constant('{}'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {patientId};
}

class SourceArtifacts extends Table {
  TextColumn get artifactId => text()();
  TextColumn get patientId => text().references(PatientProfiles, #patientId)();
  TextColumn get mediaType => text()();
  TextColumn get encryptedFilePath => text().nullable()();
  TextColumn get sha256Hash => text().unique()();
  DateTimeColumn get capturedAt => dateTime().withDefault(currentDateAndTime)();
  TextColumn get ingestionStatus =>
      text().withDefault(const Constant('PENDING'))();
  TextColumn get errorMessage => text().nullable()();
  TextColumn get title => text().withDefault(const Constant('Health record'))();

  @override
  Set<Column<Object>> get primaryKey => {artifactId};
}

class FhirResources extends Table {
  TextColumn get resourceId => text()();
  TextColumn get patientId => text().references(PatientProfiles, #patientId)();
  TextColumn get sourceArtifactId =>
      text().references(SourceArtifacts, #artifactId)();
  TextColumn get resourceType => text()();
  DateTimeColumn get effectiveDate => dateTime().nullable()();
  TextColumn get codeSystem => text().nullable()();
  TextColumn get codeValue => text().nullable()();
  TextColumn get displayName => text()();
  RealColumn get numericValue => real().nullable()();
  TextColumn get unit => text().nullable()();
  RealColumn get referenceLow => real().nullable()();
  RealColumn get referenceHigh => real().nullable()();
  TextColumn get statusFlag => text().withDefault(const Constant('NORMAL'))();
  TextColumn get fhirJson => text().withDefault(const Constant('{}'))();

  @override
  Set<Column<Object>> get primaryKey => {resourceId};
}

class ChatSessions extends Table {
  TextColumn get sessionId => text()();
  TextColumn get patientId => text().references(PatientProfiles, #patientId)();
  TextColumn get title =>
      text().withDefault(const Constant('New conversation'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {sessionId};
}

class ChatMessages extends Table {
  TextColumn get messageId => text()();
  TextColumn get sessionId => text().references(ChatSessions, #sessionId)();
  TextColumn get role => text()();
  TextColumn get body => text()();
  BoolColumn get deepThink => boolean().withDefault(const Constant(false))();
  TextColumn get citationsJson => text().withDefault(const Constant('[]'))();
  TextColumn get toolCallsJson => text().withDefault(const Constant('[]'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {messageId};
}

@DriftDatabase(
  tables: [
    PatientProfiles,
    SourceArtifacts,
    FhirResources,
    ChatSessions,
    ChatMessages,
  ],
)
class VaultDatabase extends _$VaultDatabase {
  VaultDatabase(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await customStatement('''CREATE VIRTUAL TABLE clinical_fts USING fts5(
            resource_id UNINDEXED, patient_id UNINDEXED, display_name, raw_extracted_text,
            tokenize = 'unicode61'
          )''');
      await customStatement(
        'CREATE INDEX fhir_patient_date ON fhir_resources(patient_id, effective_date)',
      );
      await customStatement(
        'CREATE INDEX artifact_patient_date ON source_artifacts(patient_id, captured_at)',
      );
    },
  );

  Future<void> ensureProfile() async {
    if (await select(patientProfiles).getSingleOrNull() != null) return;
    await into(patientProfiles).insert(
      PatientProfilesCompanion.insert(
        patientId: const Uuid().v4(),
        fullName: 'My health vault',
      ),
    );
  }

  Future<String> activePatientId() async =>
      (await select(patientProfiles).getSingle()).patientId;

  Future<String> addNote(String text, {String title = 'Health note'}) async {
    final patientId = await activePatientId();
    final normalized = text
        .trim()
        .replaceAll(RegExp(r'\s+'), ' ')
        .toLowerCase();
    final id = const Uuid().v4();
    final existing =
        await (select(sourceArtifacts)
              ..where((row) => row.sha256Hash.equals(_stableHash(normalized))))
            .getSingleOrNull();
    if (existing != null) return existing.artifactId;
    await into(sourceArtifacts).insert(
      SourceArtifactsCompanion.insert(
        artifactId: id,
        patientId: patientId,
        mediaType: 'TEXT',
        sha256Hash: _stableHash(normalized),
        ingestionStatus: const Value('PARSED'),
        title: Value(title),
      ),
    );
    await into(fhirResources).insert(
      FhirResourcesCompanion.insert(
        resourceId: const Uuid().v4(),
        patientId: patientId,
        sourceArtifactId: id,
        resourceType: 'DocumentReference',
        displayName: title,
        fhirJson: Value(
          jsonEncode({
            'resourceType': 'DocumentReference',
            'status': 'current',
            'description': text.trim(),
          }),
        ),
      ),
    );
    final resource = await (select(
      fhirResources,
    )..where((row) => row.sourceArtifactId.equals(id))).getSingle();
    await customStatement(
      'INSERT INTO clinical_fts(resource_id, patient_id, display_name, raw_extracted_text) VALUES (?, ?, ?, ?)',
      [resource.resourceId, patientId, title, text.trim()],
    );
    return id;
  }

  Future<String?> addArtifact({
    required String mediaType,
    required String encryptedPath,
    required String sha256Hash,
    required String title,
  }) async {
    final duplicate = await (select(
      sourceArtifacts,
    )..where((row) => row.sha256Hash.equals(sha256Hash))).getSingleOrNull();
    if (duplicate != null) return null;
    final id = const Uuid().v4();
    await into(sourceArtifacts).insert(
      SourceArtifactsCompanion.insert(
        artifactId: id,
        patientId: await activePatientId(),
        mediaType: mediaType,
        encryptedFilePath: Value(encryptedPath),
        sha256Hash: sha256Hash,
        title: Value(title),
      ),
    );
    return id;
  }

  Future<List<SourceArtifact>> timeline() => (select(
    sourceArtifacts,
  )..orderBy([(row) => OrderingTerm.desc(row.capturedAt)])).get();

  Future<SourceArtifact?> artifactById(String artifactId) => (select(
    sourceArtifacts,
  )..where((row) => row.artifactId.equals(artifactId))).getSingleOrNull();

  Future<void> setIngestionStatus(
    String artifactId,
    String status, {
    String? error,
  }) =>
      (update(
        sourceArtifacts,
      )..where((row) => row.artifactId.equals(artifactId))).write(
        SourceArtifactsCompanion(
          ingestionStatus: Value(status),
          errorMessage: Value(error),
        ),
      );

  Future<void> saveExtractedResource({
    required String artifactId,
    required String resourceType,
    required String displayName,
    required String fhirJson,
    String? effectiveDate,
    String? codeSystem,
    String? codeValue,
    double? numericValue,
    String? unit,
    double? referenceLow,
    double? referenceHigh,
    String statusFlag = 'NORMAL',
  }) async {
    const types = {
      'Observation',
      'MedicationRequest',
      'Condition',
      'AllergyIntolerance',
      'DiagnosticReport',
      'DocumentReference',
    };
    if (!types.contains(resourceType)) {
      throw FormatException('Unsupported FHIR resource type: $resourceType');
    }
    final artifact = await artifactById(artifactId);
    if (artifact == null) {
      throw StateError('The source artifact was removed during ingestion.');
    }
    final resourceId = const Uuid().v4();
    await transaction(() async {
      await into(fhirResources).insert(
        FhirResourcesCompanion.insert(
          resourceId: resourceId,
          patientId: artifact.patientId,
          sourceArtifactId: artifactId,
          resourceType: resourceType,
          effectiveDate: Value(
            effectiveDate == null ? null : DateTime.tryParse(effectiveDate),
          ),
          codeSystem: Value(codeSystem),
          codeValue: Value(codeValue),
          displayName: displayName,
          numericValue: Value(numericValue),
          unit: Value(unit),
          referenceLow: Value(referenceLow),
          referenceHigh: Value(referenceHigh),
          statusFlag: Value(statusFlag),
          fhirJson: Value(fhirJson),
        ),
      );
      await customStatement(
        'INSERT INTO clinical_fts(resource_id, patient_id, display_name, raw_extracted_text) VALUES (?, ?, ?, ?)',
        [resourceId, artifact.patientId, displayName, fhirJson],
      );
    });
  }

  Future<List<Map<String, Object?>>> search(String query) async {
    final patientId = await activePatientId();
    final terms = query
        .replaceAll(RegExp(r'[^\p{L}\p{N} ]', unicode: true), ' ')
        .trim();
    if (terms.isEmpty) return const [];
    final safe = terms
        .split(RegExp(r'\s+'))
        .where((term) => term.isNotEmpty)
        .map((term) => '"$term"')
        .join(' AND ');
    return customSelect(
      '''SELECT f.resource_id, f.source_artifact_id, a.title AS source_title,
                f.display_name, f.effective_date, f.numeric_value, f.unit, f.fhir_json,
                clinical_fts.raw_extracted_text
         FROM clinical_fts
         JOIN fhir_resources f ON f.resource_id = clinical_fts.resource_id
         JOIN source_artifacts a ON a.artifact_id = f.source_artifact_id
         WHERE clinical_fts MATCH ? AND f.patient_id = ? LIMIT 30''',
      variables: [Variable.withString(safe), Variable.withString(patientId)],
    ).get().then((rows) => rows.map((row) => row.data).toList());
  }

  Future<List<FhirResource>> labs() async {
    final patientId = await activePatientId();
    return (select(fhirResources)
          ..where((row) => row.patientId.equals(patientId))
          ..where((row) => row.numericValue.isNotNull())
          ..orderBy([(row) => OrderingTerm.asc(row.effectiveDate)]))
        .get();
  }

  Future<List<FhirResource>> allResources() async {
    final patientId = await activePatientId();
    return (select(
      fhirResources,
    )..where((row) => row.patientId.equals(patientId))).get();
  }

  Future<String> createChatSession(String title) async {
    final id = const Uuid().v4();
    await into(chatSessions).insert(
      ChatSessionsCompanion.insert(
        sessionId: id,
        patientId: await activePatientId(),
        title: Value(title),
      ),
    );
    return id;
  }

  Future<void> addChatMessage({
    required String sessionId,
    required String role,
    required String body,
    bool deepThink = false,
    List<String> citations = const [],
    List<String> toolCalls = const [],
  }) async {
    await into(chatMessages).insert(
      ChatMessagesCompanion.insert(
        messageId: const Uuid().v4(),
        sessionId: sessionId,
        role: role,
        body: body,
        deepThink: Value(deepThink),
        citationsJson: Value(jsonEncode(citations)),
        toolCallsJson: Value(jsonEncode(toolCalls)),
      ),
    );
  }
}

String _stableHash(String value) {
  return sha256.convert(utf8.encode(value)).toString();
}

Future<String> _databaseKey() async {
  const storage = FlutterSecureStorage();
  final saved = await storage.read(key: 'vault.database.key');
  if (saved != null) return saved;
  final random = math.Random.secure();
  final key = base64UrlEncode(
    List<int>.generate(32, (_) => random.nextInt(256)),
  );
  await storage.write(key: 'vault.database.key', value: key);
  return key;
}

Future<List<int>> vaultEncryptionKey() async =>
    base64Url.decode(await _databaseKey());

Future<VaultDatabase> openVaultDatabase({File? databaseFile}) async {
  final directory = await getApplicationSupportDirectory();
  final file =
      databaseFile ?? File(p.join(directory.path, 'health_vault.sqlite'));
  final key = await _databaseKey();
  final db = VaultDatabase(
    NativeDatabase.createInBackground(
      file,
      isolateSetup: () {
        if (Platform.isAndroid) {
          open.overrideFor(OperatingSystem.android, openCipherOnAndroid);
        }
      },
      setup: (database) {
        if (Platform.isAndroid &&
            database.select('PRAGMA cipher_version').isEmpty) {
          throw StateError('SQLCipher failed to load on Android.');
        }
        database.execute("PRAGMA key = '$key'");
      },
    ),
  );
  await db.customSelect('SELECT count(*) FROM sqlite_master').get();
  await db.ensureProfile();
  return db;
}
