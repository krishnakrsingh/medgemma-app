import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class ModelFileInfo {
  const ModelFileInfo({required this.path, this.sha256, this.sizeBytes});

  final String path;
  final String? sha256;
  final int? sizeBytes;

  String get fileName => path.split('/').last;
}

class ModelDownloadProgress {
  const ModelDownloadProgress({
    required this.receivedBytes,
    required this.totalBytes,
    required this.bytesPerSecond,
  });

  final int receivedBytes;
  final int totalBytes;
  final double bytesPerSecond;
}

class ModelManager {
  static const repository = 'litert-community/medgemma-2-e4b-it-litert-lm';
  static const _tokenKey = 'huggingface.read.token';
  static const _storage = FlutterSecureStorage();
  static final _client = http.Client();

  bool _paused = false;
  Completer<void>? _resumeSignal;

  Future<String?> savedToken() => _storage.read(key: _tokenKey);

  Future<void> saveToken(String token) async {
    final trimmed = token.trim();
    if (!trimmed.startsWith('hf_')) {
      throw const FormatException('Enter a Hugging Face read token.');
    }
    await _storage.write(key: _tokenKey, value: trimmed);
  }

  Future<List<ModelFileInfo>> modelFiles() async {
    final token = await savedToken();
    if (token == null) {
      throw StateError('Save an authorized Hugging Face token first.');
    }
    final response = await _client.get(
      Uri.https('huggingface.co', '/api/models/$repository/tree/main', {
        'recursive': 'true',
      }),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response.statusCode != 200) {
      throw HttpException(
        'Hugging Face returned ${response.statusCode}. Confirm access to the gated model repository.',
      );
    }
    return (jsonDecode(response.body) as List<Object?>)
        .whereType<Map<String, Object?>>()
        .map((entry) {
          final lfs = entry['lfs'];
          final oid = lfs is Map<String, Object?> ? lfs['oid'] : null;
          final size = lfs is Map<String, Object?>
              ? lfs['size']
              : entry['size'];
          final hash = oid is String && oid.startsWith('sha256:')
              ? oid.substring('sha256:'.length)
              : null;
          return ModelFileInfo(
            path: entry['path'] is String ? entry['path']! as String : '',
            sha256: hash,
            sizeBytes: size is int ? size : null,
          );
        })
        .where((file) => file.path.endsWith('.litertlm'))
        .toList(growable: false);
  }

  Future<Directory> modelsDirectory() async {
    final external = await getExternalStorageDirectory();
    final root = external ?? await getApplicationSupportDirectory();
    final directory = Directory(p.join(root.path, 'models'));
    await directory.create(recursive: true);
    return directory;
  }

  void pauseDownload() {
    _paused = true;
    _resumeSignal ??= Completer<void>();
  }

  void resumeDownload() {
    _paused = false;
    final signal = _resumeSignal;
    _resumeSignal = null;
    if (signal != null && !signal.isCompleted) signal.complete();
  }

  Future<void> _waitIfPaused() async {
    while (_paused) {
      final signal = _resumeSignal ??= Completer<void>();
      await signal.future;
    }
  }

  Future<File> download(
    ModelFileInfo model,
    void Function(ModelDownloadProgress progress) onProgress,
  ) async {
    final token = await savedToken();
    if (token == null) {
      throw StateError('Save an authorized Hugging Face token first.');
    }
    final directory = await modelsDirectory();
    final output = File(p.join(directory.path, p.basename(model.fileName)));
    final partial = File('${output.path}.part');
    final offset = await partial.exists() ? await partial.length() : 0;
    final uri = Uri.https(
      'huggingface.co',
      '/$repository/resolve/main/${model.path.split('/').map(Uri.encodeComponent).join('/')}',
    );
    final request = http.Request('GET', uri)
      ..headers.addAll({
        'Authorization': 'Bearer $token',
        if (offset > 0) 'Range': 'bytes=$offset-',
      });
    final response = await _client.send(request);
    if (response.statusCode != 200 && response.statusCode != 206) {
      throw HttpException('Download failed with HTTP ${response.statusCode}.');
    }
    final append = response.statusCode == 206 && offset > 0;
    if (append) {
      final range = response.headers['content-range'];
      final start = range == null
          ? null
          : int.tryParse(
              RegExp(r'^bytes\s+(\d+)-').firstMatch(range)?.group(1) ?? '',
            );
      if (start != offset) {
        throw HttpException('Hugging Face returned an invalid resume range.');
      }
    }
    final headerTotal = _contentRangeTotal(response.headers['content-range']);
    final totalBytes =
        model.sizeBytes ??
        headerTotal ??
        (append ? offset : 0) + (response.contentLength ?? 0);
    var received = append ? offset : 0;
    final watch = Stopwatch()..start();
    final sink = partial.openWrite(
      mode: append ? FileMode.append : FileMode.write,
    );
    try {
      await for (final chunk in response.stream) {
        await _waitIfPaused();
        sink.add(chunk);
        received += chunk.length;
        final elapsedSeconds = watch.elapsedMilliseconds / 1000;
        onProgress(
          ModelDownloadProgress(
            receivedBytes: received,
            totalBytes: totalBytes,
            bytesPerSecond: elapsedSeconds <= 0 ? 0 : received / elapsedSeconds,
          ),
        );
      }
      await sink.flush();
    } finally {
      await sink.close();
    }

    final actualSize = await partial.length();
    if (totalBytes > 0 && actualSize != totalBytes) {
      throw HttpException(
        'Model download is incomplete ($actualSize of $totalBytes bytes). Resume it to continue.',
      );
    }
    if (model.sha256 != null) {
      final digest = await sha256.bind(partial.openRead()).first;
      if (digest.toString().toLowerCase() != model.sha256!.toLowerCase()) {
        await partial.delete();
        throw const FormatException(
          'Downloaded model SHA-256 did not match Hugging Face metadata.',
        );
      }
    }
    if (await output.exists()) await output.delete();
    return partial.rename(output.path);
  }

  int? _contentRangeTotal(String? value) {
    if (value == null) return null;
    final match = RegExp(r'^bytes\s+\d+-\d+/(\d+)$').firstMatch(value);
    return match == null ? null : int.tryParse(match.group(1)!);
  }

  Future<File> importModel(String path) async {
    if (!path.toLowerCase().endsWith('.litertlm')) {
      throw const FormatException('Choose a .litertlm model file.');
    }
    final directory = await modelsDirectory();
    final outputPath = p.join(directory.path, p.basename(path));
    if (p.equals(p.normalize(path), p.normalize(outputPath))) {
      return File(path);
    }
    return File(path).copy(outputPath);
  }

  Future<File?> installedModel() async {
    final directory = await modelsDirectory();
    final candidates = <File>[];
    await for (final entity in directory.list()) {
      if (entity is File && entity.path.toLowerCase().endsWith('.litertlm')) {
        candidates.add(entity);
      }
    }
    candidates.sort((a, b) => a.path.compareTo(b.path));
    return candidates.firstOrNull;
  }
}
