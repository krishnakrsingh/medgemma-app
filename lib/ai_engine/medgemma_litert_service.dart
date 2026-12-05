import 'dart:typed_data';

import 'package:flutter_edge_ai/flutter_edge_ai.dart';
import 'package:flutter_edge_ai_litertlm/flutter_edge_ai_litertlm.dart';

import '../core/device_readiness.dart';
import 'inference_service.dart';

Future<void> initializeMedGemmaRuntime() => FlutterEdgeAi.initialize(
  inferenceEngines: const [LiteRtLmEngine(thinkingTokenBudget: 1024)],
);

class MedGemmaLiteRtService implements InferenceService {
  MedGemmaLiteRtService(this.modelPath);

  final String modelPath;
  InferenceModel? _model;
  Duration? loadTime;
  String get backend => _model?.activeBackend?.name.toUpperCase() ?? 'UNKNOWN';

  static final Map<String, Future<void>> _installations = {};

  Future<void> _ensureInstalled() => _installations.putIfAbsent(
    modelPath,
    () => FlutterEdgeAi.installModel(
      modelType: ModelType.gemma4,
      fileType: ModelFileType.litertlm,
    ).fromFile(modelPath).install(),
  );

  Future<void> load() async {
    if (_model != null) return;
    final watch = Stopwatch()..start();
    await _checkDeviceReadiness();
    await _ensureInstalled();
    try {
      _model = await _activeModel();
    } catch (acceleratorError) {
      try {
        _model = await _activeModel(backend: PreferredBackend.cpu);
      } catch (cpuError) {
        Error.throwWithStackTrace(
          StateError('Accelerator load failed: $acceleratorError; CPU fallback failed: $cpuError'),
          StackTrace.current,
        );
      }
    }
    final warmup = await _model!.openChat(
      enableThinking: false,
      maxOutputTokens: 8,
      modelType: ModelType.gemma4,
      supportImage: true,
      supportAudio: true,
    );
    await warmup.close();
    watch.stop();
    loadTime = watch.elapsed;
  }

  @override
  Future<InferenceAnswer> answer(
    String question, {
    required bool deepThink,
    String? mediaType,
    Uint8List? mediaBytes,
    TokenCallback? onToken,
    TokenCallback? onThinking,
  }) async {
    await load();
    final chat = await _model!.openChat(
      enableThinking: deepThink,
      maxOutputTokens: deepThink ? 1536 : 768,
      modelType: ModelType.gemma4,
      supportImage: true,
      supportAudio: true,
      systemInstruction:
          'You are MedGemma, a local assistant for health questions. Give clear, careful, evidence-aware answers. Do not claim to diagnose or prescribe. When discussing symptoms or results, encourage professional medical care when appropriate. State uncertainty. Keep the answer concise and useful.',
    );
    final text = StringBuffer();
    final thinking = StringBuffer();
    try {
      await chat.addQueryChunk(
        Message(
          text: question,
          isUser: true,
          images: mediaType == 'IMAGE' && mediaBytes != null
              ? [mediaBytes]
              : const [],
          audioBytes: mediaType == 'AUDIO' ? mediaBytes : null,
        ),
      );
      await for (final response in chat.generateChatResponseAsync()) {
        switch (response) {
          case TextResponse(:final token):
            text.write(token);
            onToken?.call(token);
          case ThinkingResponse(:final content):
            if (deepThink) {
              thinking.write(content);
              onThinking?.call(content);
            }
          case FunctionCallResponse() || ParallelFunctionCallResponse():
            throw StateError('Unexpected tool call from a tool-free Chat session.');
        }
      }
      final answer = text.toString().trim();
      if (answer.isEmpty) {
        throw StateError('MedGemma produced no final response. Please retry.');
      }
      return InferenceAnswer(text: answer, thinking: thinking.toString());
    } finally {
      await chat.close();
    }
  }

  Future<void> _checkDeviceReadiness() async {
    final memory = await DeviceReadiness().read();
    if (memory.totalBytes < DeviceReadiness.minimumTotalBytes ||
        memory.availableBytes < DeviceReadiness.minimumAvailableBytes) {
      throw StateError(
        'MedGemma needs at least ${_formatGb(DeviceReadiness.minimumAvailableBytes)} GB available RAM. The device currently reports ${_formatGb(memory.availableBytes)} GB available.',
      );
    }
  }

  Future<InferenceModel> _activeModel({PreferredBackend? backend}) =>
      FlutterEdgeAi.getActiveModel(
        maxTokens: 4096,
        preferredBackend: backend,
        supportAudio: true,
        supportImage: true,
        multimodalOrder: const MultimodalOrder(
          images: MediaPosition.beforeText,
          audio: MediaPosition.afterText,
        ),
      );

  Future<void> dispose() async {
    final model = _model;
    _model = null;
    await model?.close();
  }
}

String _formatGb(int bytes) => (bytes / 1024 / 1024 / 1024).toStringAsFixed(1);
