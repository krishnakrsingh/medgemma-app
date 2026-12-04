import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_edge_ai/flutter_edge_ai.dart';
import 'package:flutter_edge_ai_litertlm/flutter_edge_ai_litertlm.dart';
import 'package:integration_test/integration_test.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'package:med_vault/ai_engine/model_manager.dart';
import 'package:med_vault/ai_engine/sql_sandbox.dart';
import 'package:med_vault/app/app_database_provider.dart';
import 'package:med_vault/app/health_vault_app.dart';
import 'package:med_vault/app/inference_service_provider.dart';
import 'package:med_vault/core/secure_file_vault.dart';
import 'package:med_vault/data/vault_database.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('SQLCipher, encrypted file import and model-not-installed UI', (
    tester,
  ) async {
    await FlutterEdgeAi.initialize(
      inferenceEngines: const [LiteRtLmEngine(thinkingTokenBudget: 1024)],
    );

    final support = await getApplicationSupportDirectory();
    final databaseFile = File(p.join(support.path, 'integration-check.sqlite'));
    if (await databaseFile.exists()) await databaseFile.delete();
    final database = await openVaultDatabase(databaseFile: databaseFile);
    final patientId = await database.activePatientId();
    await database.addNote('Device integration record');
    expect(await database.search('integration'), isNotEmpty);

    final sandbox = ReadOnlyClinicalSql(database);
    final rows = await sandbox.query(
      'SELECT patient_id, full_name FROM patient_profiles',
      patientId,
    );
    expect(rows, isNotEmpty);
    await expectLater(
      sandbox.query(
        'DELETE FROM patient_profiles WHERE patient_id = "$patientId"',
        patientId,
      ),
      throwsFormatException,
    );

    await database.close();
    final header = await databaseFile
        .openRead(0, 16)
        .fold<List<int>>(<int>[], (bytes, chunk) => bytes..addAll(chunk));
    expect(header.length, 16);
    expect(
      utf8.decode(header, allowMalformed: true),
      isNot(startsWith('SQLite format 3\u0000')),
      reason: 'SQLCipher files must not expose the plaintext SQLite header.',
    );
    await databaseFile.delete();

    final workflowFile = File(
      p.join(support.path, 'integration-workflow.sqlite'),
    );
    if (await workflowFile.exists()) await workflowFile.delete();
    final appDatabase = await openVaultDatabase(databaseFile: workflowFile);
    final fileVault = SecureFileVault(appDatabase);
    final workDir = await getTemporaryDirectory();
    final fixtures = <({String name, String type, List<int> bytes})>[
      (
        name: 'integration-image.png',
        type: 'IMAGE',
        bytes: base64Decode(
          'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO7+6O0AAAAASUVORK5CYII=',
        ),
      ),
      (
        name: 'integration-report.pdf',
        type: 'PDF',
        bytes: utf8.encode(
          '%PDF-1.4\n1 0 obj<</Type/Catalog/Pages 2 0 R>>endobj\n2 0 obj<</Type/Pages/Count 0/Kids[]>>endobj\ntrailer<</Root 1 0 R>>\n%%EOF',
        ),
      ),
      (name: 'integration-voice.wav', type: 'AUDIO', bytes: _wavSilence()),
    ];
    for (final fixture in fixtures) {
      final source = File(p.join(workDir.path, fixture.name));
      await source.writeAsBytes(fixture.bytes, flush: true);
      final artifactId = await fileVault.importFile(
        source,
        mediaType: fixture.type,
        title: fixture.name,
      );
      expect(artifactId, isNotNull);
      expect(
        await fileVault.importFile(
          source,
          mediaType: fixture.type,
          title: fixture.name,
        ),
        isNull,
        reason: 'Identical file imports must deduplicate by SHA-256.',
      );
      final artifact = await appDatabase.artifactById(artifactId!);
      expect(artifact?.encryptedFilePath, isNotNull);
      final stored = File(artifact!.encryptedFilePath!);
      expect(await stored.readAsBytes(), isNot(equals(fixture.bytes)));
      expect(await fileVault.decryptFile(stored.path), fixture.bytes);
      await source.delete();
    }

    final modelManager = ModelManager();
    final modelsDirectory = await modelManager.modelsDirectory();
    final probeModel = File(
      p.join(modelsDirectory.path, 'device-probe.litertlm'),
    );
    await probeModel.writeAsBytes(const [1, 2, 3]);
    expect((await modelManager.installedModel())?.path, probeModel.path);
    await probeModel.delete();
    expect(await modelManager.installedModel(), isNull);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWith((ref) async => appDatabase),
        ],
        child: const HealthVaultApp(),
      ),
    );
    await tester.pumpAndSettle(const Duration(seconds: 2));
    expect(find.text('Summary'), findsWidgets);
    expect(find.text('Vault'), findsWidgets);
    expect(find.text('Ask AI'), findsWidgets);

    await tester.tap(find.text('Vault').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ask AI').last);
    await tester.pumpAndSettle();
    expect(find.text('Model not installed'), findsOneWidget);
    expect(
      tester.widget<TextField>(find.byType(TextField).last).enabled,
      isFalse,
    );
    expect(
      ProviderScope.containerOf(
        tester.element(find.byType(HealthVaultApp)),
      ).read(inferenceServiceProvider),
      isNull,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
    if (await workflowFile.exists()) await workflowFile.delete();
  });
}

List<int> _wavSilence() {
  const sampleRate = 16000;
  const sampleCount = 160;
  const dataBytes = sampleCount * 2;
  final bytes = ByteData(44 + dataBytes);
  void ascii(int offset, String value) {
    for (var i = 0; i < value.length; i++) {
      bytes.setUint8(offset + i, value.codeUnitAt(i));
    }
  }

  ascii(0, 'RIFF');
  bytes.setUint32(4, 36 + dataBytes, Endian.little);
  ascii(8, 'WAVE');
  ascii(12, 'fmt ');
  bytes.setUint32(16, 16, Endian.little);
  bytes.setUint16(20, 1, Endian.little);
  bytes.setUint16(22, 1, Endian.little);
  bytes.setUint32(24, sampleRate, Endian.little);
  bytes.setUint32(28, sampleRate * 2, Endian.little);
  bytes.setUint16(32, 2, Endian.little);
  bytes.setUint16(34, 16, Endian.little);
  ascii(36, 'data');
  bytes.setUint32(40, dataBytes, Endian.little);
  return bytes.buffer.asUint8List();
}
