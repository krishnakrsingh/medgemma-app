import 'dart:convert';

import 'package:flutter/services.dart';

import '../ai_engine/inference_service.dart';
import '../data/vault_database.dart';
import '../core/secure_file_vault.dart';

class IngestionWorker {
  const IngestionWorker(this.database);
  final VaultDatabase database;
  static const _channel = MethodChannel('com.medvault.health_vault/device');

  Future<void> processArtifact(
    String artifactId,
    InferenceService inference,
  ) async {
    final artifact = await database.artifactById(artifactId);
    if (artifact == null || artifact.encryptedFilePath == null) return;
    await database.setIngestionStatus(artifactId, 'PARSING');
    try {
      final bytes = Uint8List.fromList(
        await SecureFileVault(
          database,
        ).decryptFile(artifact.encryptedFilePath!),
      );
      final outputs = <String>[];
      switch (artifact.mediaType) {
        case 'IMAGE':
          outputs.add(
            await inference.extractMedia(mediaType: 'IMAGE', bytes: bytes),
          );
          break;
        case 'AUDIO':
          outputs.add(
            await inference.extractMedia(mediaType: 'AUDIO', bytes: bytes),
          );
          break;
        case 'PDF':
          outputs.addAll(await _extractPdf(bytes, inference));
          break;
        case 'TEXT':
          outputs.add(
            await inference.extract(utf8.decode(bytes, allowMalformed: true)),
          );
          break;
        default:
          throw FormatException(
            'Unsupported source type: ${artifact.mediaType}',
          );
      }
      var written = 0;
      for (final output in outputs) {
        for (final resource in _decodeResources(output)) {
          await database.saveExtractedResource(
            artifactId: artifactId,
            resourceType: resource.type,
            displayName: resource.displayName,
            fhirJson: jsonEncode(resource.data),
            effectiveDate: resource.effectiveDate,
            codeSystem: resource.codeSystem,
            codeValue: resource.codeValue,
            numericValue: resource.numericValue,
            unit: resource.unit,
            referenceLow: resource.referenceLow,
            referenceHigh: resource.referenceHigh,
            statusFlag: resource.statusFlag,
          );
          written++;
        }
      }
      if (written == 0) {
        throw const FormatException(
          'No supported FHIR resources were extracted.',
        );
      }
      await database.setIngestionStatus(artifactId, 'PARSED');
      HapticFeedback.mediumImpact();
    } catch (error) {
      await database.setIngestionStatus(
        artifactId,
        'FAILED',
        error: error.toString(),
      );
    }
  }

  Future<List<String>> _extractPdf(
    Uint8List bytes,
    InferenceService inference,
  ) async {
    final firstPage = await _renderPdf(bytes, 0);
    final pageCount = firstPage['pageCount'] as int;
    final outputs = <String>[];
    for (var page = 0; page < pageCount; page++) {
      final rendered = page == 0 ? firstPage : await _renderPdf(bytes, page);
      outputs.add(
        await inference.extractMedia(
          mediaType: 'IMAGE',
          bytes: rendered['png'] as Uint8List,
        ),
      );
    }
    return outputs;
  }

  Future<Map<String, Object?>> _renderPdf(Uint8List bytes, int page) async {
    final result = await _channel.invokeMapMethod<String, Object?>(
      'renderPdfPage',
      {'bytes': bytes, 'page': page},
    );
    if (result == null ||
        result['png'] is! Uint8List ||
        result['pageCount'] is! int) {
      throw const FormatException('Could not render this PDF page.');
    }
    return result;
  }

  List<_ExtractedResource> _decodeResources(String response) {
    final json = jsonDecode(response);
    final root = _map(json);
    final entries = root['resourceType'] == 'Bundle' ? root['entry'] : null;
    final values = entries is List<Object?>
        ? entries.map((entry) => _map(_map(entry)['resource'])).toList()
        : [root];
    return values
        .where((value) => value.isNotEmpty)
        .map(_ExtractedResource.parse)
        .toList(growable: false);
  }
}

class _ExtractedResource {
  const _ExtractedResource({
    required this.data,
    required this.type,
    required this.displayName,
    this.effectiveDate,
    this.codeSystem,
    this.codeValue,
    this.numericValue,
    this.unit,
    this.referenceLow,
    this.referenceHigh,
    required this.statusFlag,
  });
  final Map<String, Object?> data;
  final String type;
  final String displayName;
  final String? effectiveDate;
  final String? codeSystem;
  final String? codeValue;
  final double? numericValue;
  final String? unit;
  final double? referenceLow;
  final double? referenceHigh;
  final String statusFlag;

  static _ExtractedResource parse(Map<String, Object?> data) {
    final type = data['resourceType'];
    if (type is! String) {
      throw const FormatException('FHIR resource is missing resourceType.');
    }
    final code = _map(data['code']);
    final coding = _map(_list(code['coding']).firstOrNull);
    final medication = _map(data['medicationCodeableConcept']);
    final medicationCoding = _map(_list(medication['coding']).firstOrNull);
    final display =
        code['text'] as String? ??
        coding['display'] as String? ??
        medication['text'] as String? ??
        medicationCoding['display'] as String? ??
        data['description'] as String? ??
        type;
    final quantity = _map(data['valueQuantity']);
    final range = _map(_list(data['referenceRange']).firstOrNull);
    final low = _map(range['low'])['value'];
    final high = _map(range['high'])['value'];
    final interpretation = _map(_list(data['interpretation']).firstOrNull);
    final interpretationCode = _map(
      _list(interpretation['coding']).firstOrNull,
    )['code']?.toString().toUpperCase();
    final flag = switch (interpretationCode) {
      'H' || 'HIGH' || 'HH' => 'HIGH',
      'L' || 'LOW' || 'LL' => 'LOW',
      'CRITICAL' => 'CRITICAL',
      _ => 'NORMAL',
    };
    return _ExtractedResource(
      data: data,
      type: type,
      displayName: display,
      effectiveDate:
          data['effectiveDateTime'] as String? ??
          data['issued'] as String? ??
          data['date'] as String?,
      codeSystem: coding['system'] as String?,
      codeValue: coding['code'] as String?,
      numericValue: quantity['value'] is num
          ? (quantity['value'] as num).toDouble()
          : null,
      unit: quantity['unit'] as String?,
      referenceLow: low is num ? low.toDouble() : null,
      referenceHigh: high is num ? high.toDouble() : null,
      statusFlag: flag,
    );
  }
}

Map<String, Object?> _map(Object? value) =>
    value is Map<String, Object?> ? value : const {};
List<Object?> _list(Object? value) => value is List<Object?> ? value : const [];
