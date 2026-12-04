import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../ai_engine/inference_service.dart';

final inferenceServiceProvider = StateProvider<InferenceService?>(
  (ref) => null,
);
