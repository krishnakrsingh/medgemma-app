import 'dart:typed_data';

abstract interface class InferenceService {
  String get name;
  Future<InferenceAnswer> answer(
    String question, {
    required bool deepThink,
    required List<String> localContext,
  });
  Future<String> extract(String text);
  Future<String> extractMedia({
    required String mediaType,
    required Uint8List bytes,
  });
}

class InferenceAnswer {
  const InferenceAnswer({
    required this.text,
    this.citedArtifactIds = const [],
    this.toolCalls = const [],
  });

  final String text;
  final List<String> citedArtifactIds;
  final List<String> toolCalls;
}
