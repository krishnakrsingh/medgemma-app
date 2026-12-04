import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app/app_database_provider.dart';
import 'app/health_vault_app.dart';
import 'ai_engine/medgemma_litert_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.portraitUp,
  ]);
  await initializeMedGemmaRuntime();
  runApp(const ProviderScope(child: HealthVaultBootstrap()));
}

class HealthVaultBootstrap extends ConsumerWidget {
  const HealthVaultBootstrap({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final database = ref.watch(appDatabaseProvider);
    return database.when(
      data: (_) => const HealthVaultApp(),
      loading: () => MaterialApp(
        theme: ThemeData(fontFamily: GoogleFonts.inter().fontFamily),
        home: const Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
      error: (error, _) => MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text('Could not open the encrypted vault: $error'),
          ),
        ),
      ),
    );
  }
}
