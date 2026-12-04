import 'dart:typed_data';

import 'package:flutter_edge_ai/flutter_edge_ai.dart';
import 'package:flutter_edge_ai_litertlm/flutter_edge_ai_litertlm.dart';

import '../core/device_readiness.dart';
import '../data/vault_database.dart';
import 'clinical_agent_tools.dart';
import 'inference_service.dart';

Future<void> initializeMedGemmaRuntime() => FlutterEdgeAi.initialize(
  inferenceEngines: const [LiteRtLmEngine(thinkingTokenBudget: 1024)],
);

class MedGemmaLiteRtService implements InferenceService {
  MedGemmaLiteRtService(this.modelPath, this.database);

  final String modelPath;
  final VaultDatabase database;

  static final Map<String, Future<void>> _installations = {};

  Future<void> _ensureInstalled() => _installations.putIfAbsent(
    modelPath,
    () => FlutterEdgeAi.installModel(
      modelType: ModelType.gemma4,
      fileType: ModelFileType.litertlm,
    ).fromFile(modelPath).install(),
  );

  @override
  String get name => 'MedGemma 2 · on device';

  @override
  Future<InferenceAnswer> answer(
    String question, {
    required bool deepThink,
    required List<String> localContext,
  }) async {
    await _checkDeviceReadiness();
    await _ensureInstalled();
    final model = await _activeModel();
    final tools = ClinicalAgentTools(database);
    final chat = await model.openChat(
      enableThinking: deepThink,
      maxOutputTokens: deepThink ? 1536 : 768,
      modelType: ModelType.gemma4,
      tools: ClinicalAgentTools.definitions,
      supportsFunctionCalls: true,
      supportImage: true,
      supportAudio: true,
      systemInstruction:
          'You organize personal health records for a doctor visit. Use only the supplied local records and tools. Search records before answering questions about a patient. Never diagnose, prescribe, invent record facts, or claim medical certainty. Cite source titles and dates returned by search_clinical_records. Clinical calculations must use the corresponding calculation tool. If records do not answer a question, say so. End with a concise answer.',
    );
    final citedIds = <String>{};
    final toolCalls = <String>[];
    try {
      await chat.addQueryChunk(
        Message.text(
          text:
              '''LOCAL RECORD INDEX:
${localContext.join('\n')}

QUESTION: $question''',
          isUser: true,
        ),
      );
      final response = StringBuffer();
      await for (final chunk in chat.generateChatResponseWithTools(
        maxToolTurns: 6,
        onToolCall: (call) async {
          final result = await tools.execute(call);
          toolCalls.add(call.name);
          final rows = result['records'];
          if (rows is List<Object?>) {
            for (final row in rows) {
              if (row is Map<String, Object?> &&
                  row['source_artifact_id'] is String) {
                citedIds.add(row['source_artifact_id']! as String);
              }
            }
          }
          return result;
        },
      )) {
        if (chunk is TextResponse) response.write(chunk.token);
      }
      final text = response.toString().trim();
      if (text.isEmpty) {
        throw StateError('MedGemma produced no final response. Please retry.');
      }
      return InferenceAnswer(
        text: text,
        citedArtifactIds: citedIds.toList(growable: false),
        toolCalls: toolCalls,
      );
    } finally {
      await chat.close();
      await model.close();
    }
  }

  @override
  Future<String> extract(String text) => _generate(
    '''Extract facts from this user-supplied health note as one JSON object with a FHIR R4 resourceType and description. Do not infer missing clinical values. Text: $text''',
    deepThink: false,
  );

  @override
  Future<String> extractMedia({
    required String mediaType,
    required Uint8List bytes,
  }) => _generate(
    'Extract supported clinical facts from this attached $mediaType record. Return one valid FHIR R4 resource as JSON only. Include display text, dates, values, units, reference ranges, and interpretation only when visible or audible. Do not infer missing facts.',
    deepThink: false,
    mediaType: mediaType,
    mediaBytes: bytes,
  );

  Future<String> _generate(
    String prompt, {
    required bool deepThink,
    String? mediaType,
    Uint8List? mediaBytes,
  }) async {
    await _checkDeviceReadiness();
    await _ensureInstalled();
    final model = await _activeModel();
    try {
      final chat = await model.openChat(
        enableThinking: deepThink,
        maxOutputTokens: deepThink ? 1024 : 512,
        modelType: ModelType.gemma4,
        supportImage: true,
        supportAudio: true,
      );
      try {
        final message = switch (mediaType) {
          'IMAGE' => Message.withImage(
            text: prompt,
            imageBytes: mediaBytes!,
            isUser: true,
          ),
          'AUDIO' => Message.withAudio(
            text: prompt,
            audioBytes: mediaBytes!,
            isUser: true,
          ),
          _ => Message.text(text: prompt, isUser: true),
        };
        await chat.addQueryChunk(message);
        final response = StringBuffer();
        await for (final chunk in chat.generateChatResponseAsync()) {
          if (chunk is TextResponse) response.write(chunk.token);
        }
        final answer = response.toString().trim();
        if (answer.isEmpty) {
          throw StateError('MedGemma produced no extraction response.');
        }
        return answer;
      } finally {
        await chat.close();
      }
    } finally {
      await model.close();
    }
  }

  Future<void> _checkDeviceReadiness() async {
    final memory = await DeviceReadiness().read();
    if (memory.totalBytes < DeviceReadiness.minimumTotalBytes ||
        memory.availableBytes < DeviceReadiness.minimumAvailableBytes) {
      throw StateError(
        'MedGemma is not loaded because available memory is ${_formatGb(memory.availableBytes)} GB; at least ${_formatGb(DeviceReadiness.minimumAvailableBytes)} GB is required. Close other apps and retry.',
      );
    }
  }

  Future<InferenceModel> _activeModel() => FlutterEdgeAi.getActiveModel(
    maxTokens: 4096,
    supportAudio: true,
    supportImage: true,
    multimodalOrder: const MultimodalOrder(
      images: MediaPosition.beforeText,
      audio: MediaPosition.afterText,
    ),
  );
}

String _formatGb(int bytes) => (bytes / 1024 / 1024 / 1024).toStringAsFixed(1);
