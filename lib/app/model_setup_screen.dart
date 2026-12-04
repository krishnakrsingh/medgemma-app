import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../ai_engine/model_manager.dart';
import '../ai_engine/medgemma_litert_service.dart';
import '../core/device_readiness.dart';
import 'app_database_provider.dart';
import 'inference_service_provider.dart';

class ModelSetupScreen extends ConsumerStatefulWidget {
  const ModelSetupScreen({super.key});
  @override
  ConsumerState<ModelSetupScreen> createState() => _ModelSetupScreenState();
}

class _ModelSetupScreenState extends ConsumerState<ModelSetupScreen> {
  final _manager = ModelManager();
  final _token = TextEditingController();
  List<ModelFileInfo> _files = const [];
  ModelFileInfo? _selected;
  String? _installed;
  String? _adbPath;
  String? _error;
  double _progress = 0;
  double _speedBytesPerSecond = 0;
  bool _busy = false;
  bool _paused = false;
  ({int totalBytes, int availableBytes, int? anonymousBytes})? _memory;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  @override
  void dispose() {
    _token.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    try {
      final values = await Future.wait([
        _manager.installedModel(),
        _manager.modelsDirectory(),
      ]);
      final model = values[0] as File?;
      final memory = await DeviceReadiness().read();
      ref.read(inferenceServiceProvider.notifier).state = null;
      if (model != null &&
          memory.totalBytes >= DeviceReadiness.minimumTotalBytes &&
          memory.availableBytes >= DeviceReadiness.minimumAvailableBytes) {
        final database = await ref.read(appDatabaseProvider.future);
        ref.read(inferenceServiceProvider.notifier).state =
            MedGemmaLiteRtService(model.path, database);
      }
      if (mounted) {
        setState(() {
          _installed = model?.path;
          _adbPath = (values[1] as Directory).path;
          _memory = memory;
        });
      }
    } catch (error) {
      if (mounted) setState(() => _error = error.toString());
    }
  }

  Future<void> _saveToken() async {
    try {
      await _manager.saveToken(_token.text);
      setState(() {
        _busy = true;
        _error = null;
      });
      final files = await _manager.modelFiles();
      if (files.isEmpty) {
        throw StateError(
          'No .litertlm file is listed. Confirm the model terms are accepted and the repository contains accessible files.',
        );
      }
      if (mounted) {
        setState(() {
          _files = files;
          _selected = files.first;
          _busy = false;
          _token.clear();
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error.toString();
          _busy = false;
        });
      }
    }
  }

  Future<void> _download() async {
    if (_selected == null) return;
    setState(() {
      _busy = true;
      _error = null;
      _progress = 0;
    });
    try {
      final file = await _manager.download(_selected!, (progress) {
        if (mounted) {
          setState(() {
            _progress = progress.totalBytes == 0
                ? 0
                : (progress.receivedBytes / progress.totalBytes).clamp(
                    0.0,
                    1.0,
                  );
            _speedBytesPerSecond = progress.bytesPerSecond;
          });
        }
      });
      if (mounted) setState(() => _installed = file.path);
      await _activateModel(file);
      if (mounted) {
        setState(() {
          _installed = file.path;
          _busy = false;
          _progress = 1;
          _paused = false;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error.toString();
          _busy = false;
        });
      }
    }
  }

  Future<void> _import() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['litertlm'],
    );
    final path = result?.files.single.path;
    if (path == null) return;
    try {
      final file = await _manager.importModel(path);
      if (mounted) setState(() => _installed = file.path);
      await _activateModel(file);
      if (mounted) {
        setState(() {
          _installed = file.path;
          _error = null;
        });
      }
    } catch (error) {
      if (mounted) setState(() => _error = error.toString());
    }
  }

  Future<void> _activateModel(File file) async {
    final memory = await DeviceReadiness().read();
    if (memory.totalBytes < DeviceReadiness.minimumTotalBytes ||
        memory.availableBytes < DeviceReadiness.minimumAvailableBytes) {
      throw StateError(
        'Model file is installed, but the phone has only ${_gb(memory.availableBytes)} GB available. Close other apps and retry when at least ${_gb(DeviceReadiness.minimumAvailableBytes)} GB is free.',
      );
    }
    final database = await ref.read(appDatabaseProvider.future);
    ref.read(inferenceServiceProvider.notifier).state = MedGemmaLiteRtService(
      file.path,
      database,
    );
  }

  void _togglePause() {
    if (_paused) {
      _manager.resumeDownload();
    } else {
      _manager.pauseDownload();
    }
    setState(() => _paused = !_paused);
  }

  @override
  Widget build(BuildContext context) {
    final ready =
        (_memory?.totalBytes ?? 0) >= DeviceReadiness.minimumTotalBytes &&
        (_memory?.availableBytes ?? 0) >= DeviceReadiness.minimumAvailableBytes;
    return Scaffold(
      appBar: AppBar(
        title: const Text('MedGemma setup'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Run AI on this device',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w700,
              letterSpacing: -.6,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Model not installed. Install the authorized .litertlm weights to enable local AI. Health records are stored on this device.',
            style: TextStyle(color: Colors.grey.shade600, height: 1.45),
          ),
          const SizedBox(height: 18),
          _ModelCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.memory, color: Color(0xFF007AFF)),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Device memory check',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  _memory == null
                      ? 'Checking memory…'
                      : 'Total ${_gb(_memory!.totalBytes)} GB · Available ${_gb(_memory!.availableBytes)} GB',
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 7),
                Text(
                  ready
                      ? 'Meets the 6 GB total / 4.2 GB available guard.'
                      : 'Model loading requires at least 6 GB total and 4.2 GB available memory.',
                  style: TextStyle(
                    color: ready
                        ? const Color(0xFF248A3D)
                        : const Color(0xFFB57900),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (_installed != null)
            _ModelCard(
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  CupertinoIcons.checkmark_seal_fill,
                  color: Color(0xFF34C759),
                ),
                title: const Text('Model file detected'),
                subtitle: Text(
                  _installed!.split(Platform.pathSeparator).last,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          _ModelCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Download from Hugging Face',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 5),
                Text(
                  'Accept the model terms on Hugging Face first. A read token is stored in Android Keystore.',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _token,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Hugging Face read token',
                    hintText: 'hf_…',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: _busy ? null : _saveToken,
                    child: const Text('Check access and list model files'),
                  ),
                ),
                if (_files.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  DropdownButtonFormField<ModelFileInfo>(
                    initialValue: _selected,
                    items: _files
                        .map(
                          (model) => DropdownMenuItem(
                            value: model,
                            child: Text(
                              model.fileName,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: _busy
                        ? null
                        : (value) => setState(() => _selected = value),
                    decoration: const InputDecoration(
                      labelText: 'Model variant',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _busy || !ready ? null : _download,
                      child: Text(
                        _busy
                            ? (_paused ? 'Download paused' : 'Downloading…')
                            : 'Download .litertlm',
                      ),
                    ),
                  ),
                ],
                if (_progress > 0) ...[
                  const SizedBox(height: 10),
                  LinearProgressIndicator(value: _progress),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${(_progress * 100).toStringAsFixed(1)}% · ${_mbps(_speedBytesPerSecond)} MB/s',
                          style: const TextStyle(fontSize: 11),
                        ),
                      ),
                      if (_busy)
                        TextButton.icon(
                          onPressed: _togglePause,
                          icon: Icon(_paused ? Icons.play_arrow : Icons.pause),
                          label: Text(_paused ? 'Resume' : 'Pause'),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          if (_adbPath != null) ...[
            const SizedBox(height: 14),
            _ModelCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Install by USB / ADB',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Push a complete .litertlm file here, then reopen this screen to detect it:',
                    style: TextStyle(fontSize: 12, height: 1.4),
                  ),
                  const SizedBox(height: 5),
                  SelectableText(
                    '$_adbPath${Platform.pathSeparator}models',
                    style: const TextStyle(fontSize: 11),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: _busy ? null : _refresh,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Detect pushed model'),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          _ModelCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Import a model file',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _busy ? null : _import,
                    icon: const Icon(CupertinoIcons.folder),
                    label: const Text('Choose local .litertlm file'),
                  ),
                ),
              ],
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(
              _error!,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ],
          const SizedBox(height: 14),
          const Text(
            'For personal health organization & doctor prep — not a medical diagnosis.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _ModelCard extends StatelessWidget {
  const _ModelCard({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(padding: const EdgeInsets.all(16), child: child),
  );
}

String _gb(int bytes) => (bytes / 1024 / 1024 / 1024).toStringAsFixed(1);

String _mbps(double bytesPerSecond) =>
    (bytesPerSecond / 1024 / 1024).toStringAsFixed(1);
