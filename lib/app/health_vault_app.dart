import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../ai_engine/medgemma_litert_service.dart';
import '../ai_engine/model_manager.dart';

class HealthVaultApp extends StatefulWidget {
  const HealthVaultApp({super.key});

  @override
  State<HealthVaultApp> createState() => _HealthVaultAppState();
}

class _HealthVaultAppState extends State<HealthVaultApp> {
  final _messages = <_ChatMessage>[];
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final _imagePicker = ImagePicker();
  final _recorder = AudioRecorder();
  MedGemmaLiteRtService? _model;
  Uint8List? _attachment;
  String? _attachmentName;
  String? _attachmentType;
  String _status = 'Looking for MedGemma 2 E4B…';
  String? _loadError;
  bool _loading = true;
  bool _recording = false;
  bool _deepThink = false;
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadModel());
  }

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    _recorder.dispose();
    unawaited(_model?.dispose());
    super.dispose();
  }

  Future<void> _loadModel() async {
    setState(() {
      _loading = true;
      _loadError = null;
      _status = 'Looking for MedGemma 2 E4B…';
    });
    try {
      final file = await ModelManager().installedModel();
      if (file == null) {
        throw StateError('No .litertlm model found in this app’s models folder.');
      }
      if (!mounted) return;
      setState(() => _status = 'Loading MedGemma 2 E4B…');
      final service = MedGemmaLiteRtService(file.path);
      await service.load();
      if (!mounted) {
        await service.dispose();
        return;
      }
      _model = service;
      setState(() {
        _loading = false;
        _status = 'MedGemma 2 E4B · Local Ready · ${service.backend}';
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadError = '$error';
        _status = 'Model unavailable';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = MediaQuery.platformBrightnessOf(context);
    final dark = brightness == Brightness.dark;
    final colors = ColorScheme.fromSeed(
      seedColor: const Color(0xFF0A84FF),
      brightness: brightness,
      surface: dark ? Colors.black : const Color(0xFFF7F7FA),
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MedGemma Chat',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colors,
        scaffoldBackgroundColor: colors.surface,
        fontFamily: 'Roboto',
      ),
      home: Scaffold(
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: Column(
            children: [
              _header(colors),
              Expanded(child: _conversation(colors)),
              _composer(colors),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(ColorScheme colors) => Padding(
    padding: const EdgeInsets.fromLTRB(18, 12, 18, 10),
    child: Row(
      children: [
        const Icon(CupertinoIcons.sparkles, size: 20),
        const SizedBox(width: 10),
        const Expanded(
          child: Text(
            'MedGemma',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
          ),
        ),
        InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: _loading ? null : _loadModel,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest.withValues(alpha: .7),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_loading)
                  const SizedBox(
                    width: 12,
                    height: 12,
                    child: CircularProgressIndicator(strokeWidth: 1.6),
                  )
                else
                  Icon(
                    _model == null ? CupertinoIcons.exclamationmark_circle : CupertinoIcons.checkmark_circle_fill,
                    size: 14,
                    color: _model == null ? colors.error : const Color(0xFF30D158),
                  ),
                const SizedBox(width: 6),
                Text(
                  _status,
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );

  Widget _conversation(ColorScheme colors) {
    if (_messages.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _model == null ? 'Preparing your local model' : 'Hey, Krishna. Ready to dive in?',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 25, height: 1.25, letterSpacing: -.55, fontWeight: FontWeight.w500),
              ),
              if (_loadError != null) ...[
                const SizedBox(height: 14),
                Text(_loadError!, textAlign: TextAlign.center, style: TextStyle(color: colors.error, fontSize: 12)),
                const SizedBox(height: 10),
                OutlinedButton(onPressed: _loadModel, child: const Text('Retry model load')),
              ],
              if (_model != null) ...[
                const SizedBox(height: 12),
                Text(
                  'For personal health organization & doctor prep — not a medical diagnosis.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: colors.onSurfaceVariant, fontSize: 11),
                ),
              ],
            ],
          ),
        ),
      );
    }
    return ListView.builder(
      controller: _scroll,
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
      itemCount: _messages.length,
      itemBuilder: (context, index) => _messageBubble(_messages[index], colors),
    );
  }

  Widget _messageBubble(_ChatMessage message, ColorScheme colors) {
    if (message.user) {
      return Align(
        alignment: Alignment.centerRight,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 330),
          margin: const EdgeInsets.only(bottom: 20),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
          decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(21)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (message.image != null)
                ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.memory(message.image!, height: 170, fit: BoxFit.cover)),
              if (message.audioName != null) Text('♪  ${message.audioName}', style: TextStyle(color: colors.onPrimary.withValues(alpha: .8), fontSize: 12)),
              if (message.text.isNotEmpty) Text(message.text, style: TextStyle(color: colors.onPrimary, fontSize: 15, height: 1.42)),
            ],
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (message.thinking.isNotEmpty)
            Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                tilePadding: EdgeInsets.zero,
                childrenPadding: const EdgeInsets.only(bottom: 8),
                dense: true,
                title: const Text('Thinking', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                children: [Align(alignment: Alignment.centerLeft, child: Text(message.thinking, style: TextStyle(color: colors.onSurfaceVariant, fontSize: 12, height: 1.45)))],
              ),
            ),
          Text(message.text, style: const TextStyle(fontSize: 15, height: 1.5)),
          const SizedBox(height: 8),
          Text('For personal health organization & doctor prep — not a medical diagnosis.', style: TextStyle(color: colors.onSurfaceVariant.withValues(alpha: .75), fontSize: 10)),
        ],
      ),
    );
  }

  Widget _composer(ColorScheme colors) => Padding(
    padding: const EdgeInsets.fromLTRB(14, 8, 14, 10),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          decoration: BoxDecoration(
            color: colors.surfaceContainerHighest.withValues(alpha: .82),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: colors.outlineVariant.withValues(alpha: .45)),
          ),
          padding: const EdgeInsets.fromLTRB(12, 8, 8, 7),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_attachment != null)
                Row(
                  children: [
                    Icon(_attachmentType == 'IMAGE' ? CupertinoIcons.photo : CupertinoIcons.waveform, size: 16),
                    const SizedBox(width: 7),
                    Expanded(child: Text(_attachmentName ?? 'Attachment', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12))),
                    IconButton(onPressed: _clearAttachment, icon: const Icon(CupertinoIcons.xmark_circle_fill, size: 18), visualDensity: VisualDensity.compact),
                  ],
                ),
              TextField(
                controller: _input,
                enabled: _model != null && !_sending,
                minLines: 1,
                maxLines: 5,
                textCapitalization: TextCapitalization.sentences,
                onSubmitted: (_) => _send(),
                decoration: const InputDecoration(
                  hintText: 'Message MedGemma',
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 9),
                ),
              ),
              Row(
                children: [
                  IconButton(onPressed: _sending ? null : _showAttachmentOptions, icon: const Icon(CupertinoIcons.plus), tooltip: 'Add attachment'),
                  const Spacer(),
                  _modeToggle(colors),
                  const SizedBox(width: 6),
                  IconButton(
                    onPressed: _sending ? null : _toggleRecording,
                    icon: Icon(_recording ? CupertinoIcons.stop_fill : CupertinoIcons.mic),
                    color: _recording ? colors.error : null,
                    tooltip: _recording ? 'Stop voice memo' : 'Record voice memo',
                  ),
                  const SizedBox(width: 3),
                  IconButton.filled(
                    onPressed: _sending || _model == null ? null : _send,
                    icon: _sending ? const SizedBox(width: 17, height: 17, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(CupertinoIcons.arrow_up),
                    tooltip: 'Send',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );

  Widget _modeToggle(ColorScheme colors) => Container(
    decoration: BoxDecoration(color: colors.surface.withValues(alpha: .8), borderRadius: BorderRadius.circular(18)),
    padding: const EdgeInsets.all(2),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _modeButton('Fast', false, colors),
        _modeButton('Deep Think', true, colors),
      ],
    ),
  );

  Widget _modeButton(String label, bool deep, ColorScheme colors) => GestureDetector(
    onTap: _sending ? null : () => setState(() => _deepThink = deep),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(color: _deepThink == deep ? colors.primary.withValues(alpha: .16) : Colors.transparent, borderRadius: BorderRadius.circular(15)),
      child: Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: _deepThink == deep ? colors.primary : colors.onSurfaceVariant)),
    ),
  );

  Future<void> _showAttachmentOptions() async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(leading: const Icon(CupertinoIcons.camera), title: const Text('Take photo'), onTap: () { Navigator.pop(context); _pickImage(ImageSource.camera); }),
            ListTile(leading: const Icon(CupertinoIcons.photo), title: const Text('Choose from gallery'), onTap: () { Navigator.pop(context); _pickImage(ImageSource.gallery); }),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final image = await _imagePicker.pickImage(source: source, imageQuality: 92, maxWidth: 2048);
      if (image == null) return;
      final bytes = await image.readAsBytes();
      setState(() {
        _attachment = bytes;
        _attachmentName = image.name;
        _attachmentType = 'IMAGE';
      });
    } catch (error) {
      _showError('Could not attach image: $error');
    }
  }

  Future<void> _toggleRecording() async {
    if (_recording) {
      try {
        final path = await _recorder.stop();
        if (path == null) throw StateError('Voice memo was not saved.');
        final bytes = await File(path).readAsBytes();
        setState(() {
          _attachment = bytes;
          _attachmentName = 'Voice memo';
          _attachmentType = 'AUDIO';
          _recording = false;
        });
      } catch (error) {
        setState(() => _recording = false);
        _showError('Could not finish voice memo: $error');
      }
      return;
    }
    try {
      if (!await _recorder.hasPermission()) {
        throw StateError('Microphone permission is required.');
      }
      final directory = await getTemporaryDirectory();
      final path = '${directory.path}${Platform.pathSeparator}medgemma-${DateTime.now().microsecondsSinceEpoch}.wav';
      await _recorder.start(const RecordConfig(encoder: AudioEncoder.wav, sampleRate: 16000, numChannels: 1), path: path);
      setState(() => _recording = true);
    } catch (error) {
      _showError('Could not start voice memo: $error');
    }
  }

  void _clearAttachment() => setState(() {
    _attachment = null;
    _attachmentName = null;
    _attachmentType = null;
  });

  Future<void> _send() async {
    final question = _input.text.trim();
    final bytes = _attachment;
    final mediaType = _attachmentType;
    if ((question.isEmpty && bytes == null) || _model == null || _sending) return;
    final userMessage = _ChatMessage(
      user: true,
      text: question,
      image: mediaType == 'IMAGE' ? bytes : null,
      audioName: mediaType == 'AUDIO' ? _attachmentName : null,
    );
    final reply = _ChatMessage(user: false);
    final messageIndex = _messages.length + 1;
    setState(() {
      _messages.add(userMessage);
      _messages.add(reply);
      _input.clear();
      _attachment = null;
      _attachmentName = null;
      _attachmentType = null;
      _sending = true;
    });
    _scrollToEnd();
    try {
      await _model!.answer(
        question,
        deepThink: _deepThink,
        mediaType: mediaType,
        mediaBytes: bytes,
        onToken: (token) {
          if (!mounted) return;
          setState(() => _messages[messageIndex].text += token);
          _scrollToEnd();
        },
        onThinking: (token) {
          if (!mounted) return;
          setState(() => _messages[messageIndex].thinking += token);
        },
      );
      if (_messages[messageIndex].text.trim().isEmpty) {
        throw StateError('The on-device model returned no final text.');
      }
    } catch (error) {
      if (mounted) setState(() => _messages[messageIndex].text = 'Generation failed: $error');
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) _scroll.animateTo(_scroll.position.maxScrollExtent, duration: const Duration(milliseconds: 180), curve: Curves.easeOut);
    });
  }

  void _showError(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }
}

class _ChatMessage {
  _ChatMessage({required this.user, this.text = '', this.image, this.audioName});

  final bool user;
  String text;
  String thinking = '';
  final Uint8List? image;
  final String? audioName;
}
