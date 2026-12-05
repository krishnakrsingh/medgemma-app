import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app/health_vault_app.dart';
import 'ai_engine/medgemma_litert_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.portraitUp,
  ]);
  await initializeMedGemmaRuntime();
  runApp(const HealthVaultApp());
}
