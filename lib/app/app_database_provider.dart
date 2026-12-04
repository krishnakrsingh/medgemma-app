import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/vault_database.dart';

final appDatabaseProvider = FutureProvider<VaultDatabase>((ref) async {
  final database = await openVaultDatabase();
  ref.onDispose(() => unawaited(database.close()));
  return database;
});
