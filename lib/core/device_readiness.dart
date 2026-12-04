import 'package:flutter/services.dart';
import 'package:flutter_edge_ai_diagnostics/flutter_edge_ai_diagnostics.dart';

class DeviceReadiness {
  static const _channel = MethodChannel('com.medvault.health_vault/device');
  static const minimumTotalBytes = 6 * 1024 * 1024 * 1024;
  static const minimumAvailableBytes = 4200 * 1024 * 1024;

  Future<({int totalBytes, int availableBytes, int? anonymousBytes})>
  read() async {
    final native = await _channel.invokeMapMethod<String, int>('memoryInfo');
    final snapshot = await FlutterEdgeAiDiagnostics.memorySnapshot();
    return (
      totalBytes: native?['totalBytes'] ?? 0,
      availableBytes: snapshot.availableBytes ?? native?['availableBytes'] ?? 0,
      anonymousBytes: snapshot.anonymousBytes,
    );
  }

  Future<bool> canLoad() async {
    final memory = await read();
    return memory.totalBytes >= minimumTotalBytes &&
        memory.availableBytes >= minimumAvailableBytes;
  }
}
