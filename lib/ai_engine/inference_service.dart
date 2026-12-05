import 'dart:typed_data';

typedef TokenCallback = void Function(String token);

abstract interface class InferenceService {
  Future<InferenceAnswer> answer(
    String question, {
    required bool deepThink,
    String? mediaType,
    Uint8List? mediaBytes,
    TokenCallback? onToken,
    TokenCallback? onThinking,
  });
}

class InferenceAnswer {
  const InferenceAnswer({required this.text, this.thinking = ''});

  final String text;
  final String thinking;
}
