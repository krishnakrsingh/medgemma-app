import 'dart:async';
import 'dart:io';
import 'dart:convert';
import 'dart:ui';

import 'package:file_picker/file_picker.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../core/secure_file_vault.dart';
import '../ai_engine/model_manager.dart';
import '../ai_engine/medgemma_litert_service.dart';
import '../core/device_readiness.dart';
import '../data/vault_database.dart';
import '../data/ingestion_worker.dart';
import 'app_database_provider.dart';
import 'inference_service_provider.dart';
import 'model_setup_screen.dart';

class HealthVaultApp extends ConsumerStatefulWidget {
  const HealthVaultApp({super.key});

  @override
  ConsumerState<HealthVaultApp> createState() => _HealthVaultAppState();
}

class _HealthVaultAppState extends ConsumerState<HealthVaultApp> {
  ThemeMode _themeMode = ThemeMode.system;
  int _tab = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _discoverModel());
  }

  Future<void> _discoverModel() async {
    final model = await ModelManager().installedModel();
    if (model == null) return;
    final memory = await DeviceReadiness().read();
    if (!mounted ||
        memory.totalBytes < DeviceReadiness.minimumTotalBytes ||
        memory.availableBytes < DeviceReadiness.minimumAvailableBytes) {
      return;
    }
    final database = await ref.read(appDatabaseProvider.future);
    ref.read(inferenceServiceProvider.notifier).state = MedGemmaLiteRtService(
      model.path,
      database,
    );
  }

  @override
  Widget build(BuildContext context) {
    final light = _healthTheme(Brightness.light);
    final dark = _healthTheme(Brightness.dark);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Health Vault',
      theme: light,
      darkTheme: dark,
      themeMode: _themeMode,
      home: Scaffold(
        body: SafeArea(
          child: IndexedStack(
            index: _tab,
            children: [
              SummaryScreen(onSettings: _openSettings),
              const VaultScreen(),
              const AskAiScreen(),
            ],
          ),
        ),
        bottomNavigationBar: _FrostedBar(
          current: _tab,
          onChanged: (tab) {
            HapticFeedback.lightImpact();
            setState(() => _tab = tab);
          },
          onDump: _showDumpSheet,
        ),
      ),
    );
  }

  ThemeData _healthTheme(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final base = ThemeData(brightness: brightness, useMaterial3: false);
    final text = GoogleFonts.interTextTheme(base.textTheme);
    return base.copyWith(
      scaffoldBackgroundColor: dark ? Colors.black : const Color(0xFFF2F2F7),
      colorScheme: base.colorScheme.copyWith(
        primary: const Color(0xFF007AFF),
        surface: dark ? const Color(0xFF1C1C1E) : Colors.white,
      ),
      textTheme: text.copyWith(
        headlineMedium: text.headlineMedium?.copyWith(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.7,
        ),
        titleLarge: text.titleLarge?.copyWith(
          fontWeight: FontWeight.w600,
          letterSpacing: -0.35,
        ),
      ),
      cardTheme: CardThemeData(
        color: dark ? const Color(0xFF1C1C1E) : Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: dark
                ? Colors.white.withValues(alpha: .08)
                : Colors.black.withValues(alpha: .06),
          ),
        ),
      ),
    );
  }

  Future<void> _openSettings() async {
    final mode = await Navigator.of(context).push<ThemeMode>(
      CupertinoPageRoute(builder: (_) => SettingsScreen(initial: _themeMode)),
    );
    if (mode != null) setState(() => _themeMode = mode);
  }

  Future<void> _showDumpSheet() async {
    HapticFeedback.lightImpact();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const DumpSheet(),
    );
  }
}

class _FrostedBar extends StatelessWidget {
  const _FrostedBar({
    required this.current,
    required this.onChanged,
    required this.onDump,
  });
  final int current;
  final ValueChanged<int> onChanged;
  final VoidCallback onDump;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(18, 4, 18, 12),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          height: 70,
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xCC1C1C1E)
                : const Color(0xDDFFFFFF),
            border: Border.all(
              color: Theme.of(context).dividerColor.withValues(alpha: .12),
            ),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _TabButton(
                icon: CupertinoIcons.heart_fill,
                label: 'Summary',
                selected: current == 0,
                onTap: () => onChanged(0),
              ),
              _TabButton(
                icon: CupertinoIcons.square_stack_3d_up_fill,
                label: 'Vault',
                selected: current == 1,
                onTap: () => onChanged(1),
              ),
              GestureDetector(
                onTap: onDump,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFF007AFF),
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: const Icon(
                    CupertinoIcons.add,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
              _TabButton(
                icon: CupertinoIcons.sparkles,
                label: 'Ask AI',
                selected: current == 2,
                onTap: () => onChanged(2),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: SizedBox(
      width: 68,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 20,
            color: selected ? const Color(0xFF007AFF) : Colors.grey,
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? const Color(0xFF007AFF) : Colors.grey,
            ),
          ),
        ],
      ),
    ),
  );
}

class SummaryScreen extends ConsumerWidget {
  const SummaryScreen({required this.onSettings, super.key});
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(appDatabaseProvider).valueOrNull;
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(22, 14, 22, 22),
          sliver: SliverList.list(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'HEALTH VAULT',
                          style: TextStyle(
                            fontSize: 11,
                            letterSpacing: 1.5,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'Your health,\nin one place.',
                          style: TextStyle(
                            fontSize: 30,
                            height: 1.05,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.8,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: onSettings,
                    icon: const Icon(Icons.settings_outlined, size: 23),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const _SafetyNote(),
              const SizedBox(height: 18),
              _SummaryMetrics(database: db),
              const SizedBox(height: 14),
              _LabCard(db: db),
              const SizedBox(height: 14),
              _PendingCard(database: db),
              const SizedBox(height: 16),
              _SoftCard(
                child: Row(
                  children: [
                    const Icon(
                      CupertinoIcons.lock_shield,
                      color: Color(0xFF34C759),
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Stored on this device. Your records stay private.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SummaryMetrics extends StatelessWidget {
  const _SummaryMetrics({required this.database});
  final VaultDatabase? database;

  @override
  Widget build(BuildContext context) => FutureBuilder<List<FhirResource>>(
    future: database?.allResources(),
    builder: (context, snapshot) {
      final resources = snapshot.data ?? const <FhirResource>[];
      final conditions = resources
          .where((row) => row.resourceType == 'Condition')
          .toList();
      final medications = resources
          .where((row) => row.resourceType == 'MedicationRequest')
          .toList();
      return Row(
        children: [
          Expanded(
            child: _MetricCard(
              icon: CupertinoIcons.heart,
              title: 'Conditions',
              subtitle: conditions.isEmpty
                  ? 'No active conditions'
                  : '${conditions.length} · ${conditions.first.displayName}',
              color: const Color(0xFF007AFF),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _MetricCard(
              icon: Icons.medication_outlined,
              title: 'Medications',
              subtitle: medications.isEmpty
                  ? 'No medications'
                  : '${medications.length} · ${medications.first.displayName}',
              color: const Color(0xFFAF52DE),
            ),
          ),
        ],
      );
    },
  );
}

class _SafetyNote extends StatelessWidget {
  const _SafetyNote();
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
    decoration: BoxDecoration(
      color: const Color(0xFF007AFF).withValues(alpha: .08),
      borderRadius: BorderRadius.circular(14),
    ),
    child: const Text(
      'For personal health organization & doctor prep — not a medical diagnosis.',
      style: TextStyle(
        fontSize: 12,
        color: Color(0xFF2470C7),
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  @override
  Widget build(BuildContext context) => _SoftCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 14),
        Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
        ),
      ],
    ),
  );
}

class _SoftCard extends StatelessWidget {
  const _SoftCard({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(padding: const EdgeInsets.all(17), child: child),
  );
}

class _LabCard extends StatelessWidget {
  const _LabCard({required this.db});
  final VaultDatabase? db;
  @override
  Widget build(BuildContext context) => FutureBuilder<List<FhirResource>>(
    future: db?.labs(),
    builder: (context, snapshot) {
      final rows = snapshot.data ?? const <FhirResource>[];
      if (rows.isEmpty) {
        return _SoftCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Expanded(
                    child: Text(
                      'Recent lab results',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  _StatusPill(label: 'Ready', color: Color(0xFF34C759)),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Your latest lab results will appear here.',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        );
      }
      final first = rows.last;
      final flagged = rows
          .where(
            (row) =>
                row.statusFlag == 'HIGH' ||
                row.statusFlag == 'LOW' ||
                row.statusFlag == 'CRITICAL',
          )
          .toList();
      return _SoftCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Recent lab results',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
                _StatusPill(
                  label: flagged.isEmpty
                      ? 'In range'
                      : '${flagged.length} flagged',
                  color: flagged.isEmpty
                      ? const Color(0xFF34C759)
                      : const Color(0xFFFF9500),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              first.displayName,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${first.numericValue}',
                  style: const TextStyle(
                    fontSize: 29,
                    fontWeight: FontWeight.w700,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
                const SizedBox(width: 6),
                Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Text(
                    first.unit ?? '',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ),
                const Spacer(),
                Text(
                  first.effectiveDate == null
                      ? ''
                      : _date(first.effectiveDate!),
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 11),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 50,
              child: LineChart(
                LineChartData(
                  minY: 0,
                  gridData: const FlGridData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      isCurved: true,
                      color: const Color(0xFF007AFF),
                      barWidth: 2.5,
                      dotData: const FlDotData(show: false),
                      spots: rows
                          .asMap()
                          .entries
                          .map(
                            (entry) => FlSpot(
                              entry.key.toDouble(),
                              entry.value.numericValue ?? 0,
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

class _StatusPill extends StatefulWidget {
  const _StatusPill({required this.label, required this.color});
  final String label;
  final Color color;
  @override
  State<_StatusPill> createState() => _StatusPillState();
}

class _StatusPillState extends State<_StatusPill>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 850),
  )..repeat(reverse: true);
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: Tween<double>(
      begin: .72,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut)),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: widget.color.withValues(alpha: .11),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        widget.label,
        style: TextStyle(
          color: widget.color,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}

class _PendingCard extends StatelessWidget {
  const _PendingCard({required this.database});
  final VaultDatabase? database;

  @override
  Widget build(BuildContext context) => FutureBuilder<List<SourceArtifact>>(
    future: database?.timeline(),
    builder: (context, snapshot) {
      final records = snapshot.data ?? const <SourceArtifact>[];
      final pending = records
          .where(
            (artifact) =>
                artifact.ingestionStatus == 'PENDING' ||
                artifact.ingestionStatus == 'PARSING',
          )
          .length;
      final failed = records
          .where((artifact) => artifact.ingestionStatus == 'FAILED')
          .length;
      final message = pending > 0
          ? '$pending record${pending == 1 ? '' : 's'} being processed.'
          : failed > 0
          ? '$failed record${failed == 1 ? '' : 's'} need attention.'
          : 'No records waiting to be reviewed.';
      return _SoftCard(
        child: Row(
          children: [
            Icon(
              CupertinoIcons.doc_text,
              color: failed > 0
                  ? const Color(0xFFFF3B30)
                  : const Color(0xFFFF9500),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ingestion status',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
            Icon(
              pending > 0
                  ? CupertinoIcons.arrow_2_circlepath
                  : CupertinoIcons.checkmark_circle_fill,
              size: 19,
              color: pending > 0
                  ? const Color(0xFF007AFF)
                  : const Color(0xFF34C759),
            ),
          ],
        ),
      );
    },
  );
}

class VaultScreen extends ConsumerStatefulWidget {
  const VaultScreen({super.key});
  @override
  ConsumerState<VaultScreen> createState() => _VaultScreenState();
}

class _VaultScreenState extends ConsumerState<VaultScreen> {
  String search = '';
  @override
  Widget build(BuildContext context) {
    final db = ref.watch(appDatabaseProvider).valueOrNull;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Your vault',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.7,
            ),
          ),
          const SizedBox(height: 14),
          CupertinoSearchTextField(
            placeholder: 'Search records',
            onChanged: (value) => setState(() => search = value),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: FutureBuilder<List<SourceArtifact>>(
              future: db?.timeline(),
              builder: (context, snapshot) {
                var records = snapshot.data ?? const <SourceArtifact>[];
                if (search.trim().isNotEmpty) {
                  records = records
                      .where(
                        (record) => record.title.toLowerCase().contains(
                          search.toLowerCase(),
                        ),
                      )
                      .toList();
                }
                if (records.isEmpty) {
                  return Center(
                    child: Text(
                      search.isEmpty
                          ? 'Your timeline will appear here.'
                          : 'No matching records.',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  );
                }
                return ListView.separated(
                  itemCount: records.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final record = records[index];
                    return GestureDetector(
                      onTap: () => showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        builder: (_) => _SourceViewer(artifact: record),
                      ),
                      child: _SoftCard(
                        child: Row(
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: const Color(
                                  0xFF007AFF,
                                ).withValues(alpha: .09),
                                borderRadius: BorderRadius.circular(13),
                              ),
                              child: Icon(
                                _recordIcon(record.mediaType),
                                color: const Color(0xFF007AFF),
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    record.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${record.mediaType} · ${_date(record.capturedAt)}',
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              CupertinoIcons.chevron_right,
                              size: 16,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class AskAiScreen extends ConsumerStatefulWidget {
  const AskAiScreen({super.key});
  @override
  ConsumerState<AskAiScreen> createState() => _AskAiScreenState();
}

class _AskAiScreenState extends ConsumerState<AskAiScreen> {
  final _input = TextEditingController();
  final List<(String, bool, List<SourceArtifact>)> _messages = [];
  bool _deep = false;
  bool _busy = false;
  String? _sessionId;

  @override
  void initState() {
    super.initState();
    _startSession();
  }

  Future<void> _startSession() async {
    final database = await ref.read(appDatabaseProvider.future);
    _sessionId = await database.createChatSession('Health questions');
  }

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final inference = ref.watch(inferenceServiceProvider);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Ask your health AI',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.7,
                  ),
                ),
              ),
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: false, label: Text('Fast')),
                  ButtonSegment(value: true, label: Text('Deep')),
                ],
                selected: {_deep},
                showSelectedIcon: false,
                onSelectionChanged: (values) =>
                    setState(() => _deep = values.first),
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: _SafetyNote(),
        ),
        Expanded(
          child: _messages.isEmpty && inference == null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          CupertinoIcons.lock_shield,
                          size: 36,
                          color: Color(0xFF8E8E93),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Model not installed',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Install the MedGemma .litertlm weights to enable on-device answers. No AI responses are generated until then.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            height: 1.45,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 14),
                        OutlinedButton.icon(
                          onPressed: () => Navigator.push(
                            context,
                            CupertinoPageRoute<void>(
                              builder: (_) => const ModelSetupScreen(),
                            ),
                          ),
                          icon: const Icon(Icons.memory),
                          label: const Text('Set up on-device model'),
                        ),
                      ],
                    ),
                  ),
                )
              : _messages.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        CupertinoIcons.sparkles,
                        size: 34,
                        color: Colors.blue.shade400,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Ask about a result or record',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Answers cite information stored in your vault.',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(18),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) => _MessageBubble(
                    text: _messages[index].$1,
                    user: _messages[index].$2,
                    citations: _messages[index].$3,
                    onCitationTap: (artifact) =>
                        _showSourceViewer(context, artifact),
                  ),
                ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            14,
            8,
            14,
            MediaQuery.viewInsetsOf(context).bottom + 10,
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _input,
                  enabled: inference != null && !_busy,
                  minLines: 1,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'Ask about your records',
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: _busy || inference == null ? null : _send,
                icon: _busy
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(CupertinoIcons.arrow_up),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _send() async {
    final question = _input.text.trim();
    if (question.isEmpty) return;
    final inference = ref.read(inferenceServiceProvider);
    if (inference == null) return;
    setState(() {
      _messages.add((question, true, const []));
      _input.clear();
      _busy = true;
    });
    try {
      final database = await ref.read(appDatabaseProvider.future);
      final sessionId = _sessionId ??= await database.createChatSession(
        'Health questions',
      );
      await database.addChatMessage(
        sessionId: sessionId,
        role: 'user',
        body: question,
        deepThink: _deep,
      );
      final resources = await database.allResources();
      final artifacts = await database.timeline();
      final context = resources
          .map(
            (row) =>
                '${row.displayName}: ${row.numericValue ?? '—'} ${row.unit ?? ''} (${row.effectiveDate ?? 'date not recorded'}), source ${artifacts.where((artifact) => artifact.artifactId == row.sourceArtifactId).firstOrNull?.title ?? row.sourceArtifactId}',
          )
          .toList(growable: false);
      final result = await inference.answer(
        question,
        deepThink: _deep,
        localContext: context,
      );
      final citationIds = result.citedArtifactIds.toSet();
      final citations = artifacts
          .where((artifact) => citationIds.contains(artifact.artifactId))
          .toList(growable: false);
      await database.addChatMessage(
        sessionId: sessionId,
        role: 'assistant',
        body: result.text,
        deepThink: _deep,
        citations: citations
            .map((artifact) => artifact.artifactId)
            .toList(growable: false),
        toolCalls: result.toolCalls,
      );
      if (mounted) {
        setState(() {
          _messages.add((result.text, false, citations));
          _busy = false;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _messages.add(('Request failed: $error', false, const []));
          _busy = false;
        });
      }
    }
  }

  void _showSourceViewer(BuildContext context, SourceArtifact artifact) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _SourceViewer(artifact: artifact),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.text,
    required this.user,
    required this.citations,
    required this.onCitationTap,
  });
  final String text;
  final bool user;
  final List<SourceArtifact> citations;
  final ValueChanged<SourceArtifact> onCitationTap;
  @override
  Widget build(BuildContext context) => Align(
    alignment: user ? Alignment.centerRight : Alignment.centerLeft,
    child: Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      constraints: const BoxConstraints(maxWidth: 310),
      decoration: BoxDecoration(
        color: user
            ? const Color(0xFF007AFF)
            : Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
            style: TextStyle(
              color: user ? Colors.white : null,
              height: 1.4,
              fontSize: 13,
            ),
          ),
          if (!user) ...[
            const SizedBox(height: 8),
            const Text(
              'For personal health organization & doctor prep — not a medical diagnosis.',
              style: TextStyle(color: Colors.grey, fontSize: 10),
            ),
            if (citations.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: citations
                    .map(
                      (artifact) => ActionChip(
                        visualDensity: VisualDensity.compact,
                        avatar: const Icon(CupertinoIcons.doc_text, size: 12),
                        label: Text(
                          artifact.title,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onPressed: () => onCitationTap(artifact),
                      ),
                    )
                    .toList(),
              ),
            ],
          ],
        ],
      ),
    ),
  );
}

class _SourceViewer extends ConsumerStatefulWidget {
  const _SourceViewer({required this.artifact});
  final SourceArtifact artifact;

  @override
  ConsumerState<_SourceViewer> createState() => _SourceViewerState();
}

class _SourceViewerState extends ConsumerState<_SourceViewer> {
  Uint8List? _preview;
  String? _note;
  String? _error;
  int _page = 0;
  int _pageCount = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final database = await ref.read(appDatabaseProvider.future);
      if (widget.artifact.encryptedFilePath == null) {
        final resources = await database.allResources();
        final resource = resources
            .where((row) => row.sourceArtifactId == widget.artifact.artifactId)
            .firstOrNull;
        _note = resource == null
            ? null
            : (jsonDecode(resource.fhirJson)
                      as Map<String, Object?>)['description']
                  as String?;
      } else {
        final bytes = Uint8List.fromList(
          await SecureFileVault(
            database,
          ).decryptFile(widget.artifact.encryptedFilePath!),
        );
        if (widget.artifact.mediaType == 'IMAGE') {
          _preview = bytes;
        } else if (widget.artifact.mediaType == 'PDF') {
          await _renderPdf(bytes);
        }
      }
    } catch (error) {
      _error = 'Could not open this source: $error';
    }
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _renderPdf(Uint8List bytes) async {
    final result = await const MethodChannel('com.medvault.health_vault/device')
        .invokeMapMethod<String, Object?>('renderPdfPage', {
          'bytes': bytes,
          'page': _page,
        });
    _pageCount = result?['pageCount'] as int? ?? 0;
    _preview = result?['png'] as Uint8List?;
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            widget.artifact.title,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 5),
          Text(
            '${widget.artifact.mediaType} · ${_date(widget.artifact.capturedAt)}',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
          const SizedBox(height: 14),
          if (_loading) const Center(child: CircularProgressIndicator()),
          if (_error != null)
            Text(_error!, style: const TextStyle(color: Colors.red)),
          if (!_loading && _preview != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.memory(
                _preview!,
                fit: BoxFit.contain,
                height: 380,
                width: double.infinity,
              ),
            ),
          if (!_loading && _pageCount > 1)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: _page == 0 ? null : () => _changePage(-1),
                  icon: const Icon(CupertinoIcons.chevron_left),
                ),
                Text('Page ${_page + 1} of $_pageCount'),
                IconButton(
                  onPressed: _page + 1 == _pageCount
                      ? null
                      : () => _changePage(1),
                  icon: const Icon(CupertinoIcons.chevron_right),
                ),
              ],
            ),
          if (!_loading && _note != null)
            Padding(
              padding: const EdgeInsets.only(top: 14),
              child: Text(_note!, style: const TextStyle(height: 1.45)),
            ),
          if (!_loading && _preview == null && _note == null && _error == null)
            const Text(
              'The encrypted source is saved in the vault. Preview is not available for this file type.',
              style: TextStyle(color: Colors.grey),
            ),
        ],
      ),
    ),
  );

  Future<void> _changePage(int offset) async {
    final database = await ref.read(appDatabaseProvider.future);
    final bytes = Uint8List.fromList(
      await SecureFileVault(
        database,
      ).decryptFile(widget.artifact.encryptedFilePath!),
    );
    setState(() {
      _page += offset;
      _loading = true;
    });
    await _renderPdf(bytes);
    if (mounted) setState(() => _loading = false);
  }
}

class DumpSheet extends ConsumerStatefulWidget {
  const DumpSheet({super.key});
  @override
  ConsumerState<DumpSheet> createState() => _DumpSheetState();
}

class _DumpSheetState extends ConsumerState<DumpSheet> {
  final _note = TextEditingController();
  final _recorder = AudioRecorder();
  bool _saving = false;
  bool _recording = false;
  String? _recordingPath;
  @override
  void dispose() {
    _note.dispose();
    _recorder.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    child: ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          color: Theme.of(
            context,
          ).scaffoldBackgroundColor.withValues(alpha: .94),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Dump a health record',
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    _DumpAction(
                      icon: CupertinoIcons.camera,
                      label: 'Camera',
                      onTap: () => _pickFiles(source: ImageSource.camera),
                    ),
                    _DumpAction(
                      icon: CupertinoIcons.photo,
                      label: 'Gallery',
                      onTap: () => _pickFiles(source: ImageSource.gallery),
                    ),
                    _DumpAction(
                      icon: CupertinoIcons.doc,
                      label: 'PDF or file',
                      onTap: _pickFiles,
                    ),
                    _DumpAction(
                      icon: _recording
                          ? CupertinoIcons.stop_fill
                          : CupertinoIcons.mic,
                      label: _recording ? 'Stop voice' : 'Voice memo',
                      onTap: _toggleRecording,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: _note,
                  minLines: 2,
                  maxLines: 5,
                  decoration: InputDecoration(
                    hintText: 'Write a quick note…',
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _saving ? null : _saveNote,
                    child: Text(_saving ? 'Saving…' : 'Save note'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  Future<void> _saveNote() async {
    if (_note.text.trim().isEmpty) return;
    setState(() => _saving = true);
    await ref.read(appDatabaseProvider).value!.addNote(_note.text);
    HapticFeedback.mediumImpact();
    if (mounted) Navigator.pop(context);
  }

  Future<void> _pickFiles({ImageSource? source}) async {
    final List<File> selectedFiles;
    if (source == ImageSource.gallery) {
      selectedFiles = (await ImagePicker().pickMultiImage())
          .map((image) => File(image.path))
          .toList();
    } else if (source == ImageSource.camera) {
      final image = await ImagePicker().pickImage(source: source!);
      selectedFiles = image == null ? const [] : [File(image.path)];
    } else {
      final picked = await FilePicker.pickFiles(
        type: FileType.custom,
        allowMultiple: true,
        allowedExtensions: ['pdf', 'png', 'jpg', 'jpeg', 'txt'],
      );
      selectedFiles =
          picked?.files
              .where((file) => file.path != null)
              .map((file) => File(file.path!))
              .toList() ??
          const [];
    }
    if (selectedFiles.isEmpty) return;
    final db = ref.read(appDatabaseProvider).value!;
    final vault = SecureFileVault(db);
    var added = 0;
    for (final file in selectedFiles) {
      final lowerPath = file.path.toLowerCase();
      final type = RegExp(r'\.(png|jpe?g)$').hasMatch(lowerPath)
          ? 'IMAGE'
          : lowerPath.endsWith('.pdf')
          ? 'PDF'
          : 'TEXT';
      final artifactId = await vault.importFile(
        file,
        mediaType: type,
        title: file.uri.pathSegments.last,
      );
      if (artifactId != null) {
        added++;
        final inference = ref.read(inferenceServiceProvider);
        if (inference != null) {
          unawaited(IngestionWorker(db).processArtifact(artifactId, inference));
        }
      }
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            added == 0
                ? 'These files are already in your vault.'
                : ref.read(inferenceServiceProvider) == null
                ? 'Added $added file${added == 1 ? '' : 's'} encrypted. Install MedGemma to extract records.'
                : 'Added $added file${added == 1 ? '' : 's'} to your vault.',
          ),
        ),
      );
    }
    if (mounted) Navigator.pop(context);
  }

  Future<void> _toggleRecording() async {
    if (!_recording) {
      if (!await _recorder.hasPermission()) return;
      final dir = await getTemporaryDirectory();
      _recordingPath =
          '${dir.path}/health-note-${DateTime.now().millisecondsSinceEpoch}.wav';
      await _recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.wav,
          sampleRate: 16000,
          numChannels: 1,
        ),
        path: _recordingPath!,
      );
      if (mounted) setState(() => _recording = true);
      return;
    }
    final path = await _recorder.stop();
    if (path == null) return;
    final id = await SecureFileVault(
      ref.read(appDatabaseProvider).value!,
    ).importFile(File(path), mediaType: 'AUDIO', title: 'Voice memo');
    final inference = ref.read(inferenceServiceProvider);
    if (id != null && inference != null) {
      unawaited(
        IngestionWorker(
          ref.read(appDatabaseProvider).value!,
        ).processArtifact(id, inference),
      );
    }
    if (mounted) {
      setState(() => _recording = false);
      HapticFeedback.mediumImpact();
      Navigator.pop(context);
    }
    if (id == null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('That voice memo is already in your vault.'),
        ),
      );
    }
    if (id != null && inference == null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Voice memo encrypted. Install MedGemma to extract records.',
          ),
        ),
      );
    }
  }
}

class _DumpAction extends StatelessWidget {
  const _DumpAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(15),
    child: Container(
      width: 92,
      height: 76,
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Theme.of(context).dividerColor.withValues(alpha: .12),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: const Color(0xFF007AFF), size: 21),
          const SizedBox(height: 7),
          Text(
            label,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    ),
  );
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({required this.initial, super.key});
  final ThemeMode initial;
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late ThemeMode mode = widget.initial;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Settings'),
      backgroundColor: Colors.transparent,
      elevation: 0,
    ),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Appearance',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        _SoftCard(
          child: DropdownButton<ThemeMode>(
            value: mode,
            isExpanded: true,
            underline: const SizedBox.shrink(),
            items: const [
              DropdownMenuItem(value: ThemeMode.system, child: Text('System')),
              DropdownMenuItem(value: ThemeMode.light, child: Text('Light')),
              DropdownMenuItem(value: ThemeMode.dark, child: Text('OLED dark')),
            ],
            onChanged: (value) => setState(() => mode = value ?? mode),
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'Model',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        _SoftCard(
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.memory, color: Color(0xFF007AFF)),
            title: const Text('MedGemma setup'),
            subtitle: const Text('Optional on-device model'),
            trailing: const Icon(CupertinoIcons.chevron_right),
            onTap: () => Navigator.push(
              context,
              CupertinoPageRoute<void>(
                builder: (_) => const ModelSetupScreen(),
              ),
            ),
          ),
        ),
        const SizedBox(height: 22),
        const _SafetyNote(),
      ],
    ),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: () => Navigator.pop(context, mode),
      icon: const Icon(CupertinoIcons.checkmark),
      label: const Text('Done'),
    ),
  );
}

IconData _recordIcon(String type) => switch (type) {
  'IMAGE' => CupertinoIcons.photo,
  'PDF' => CupertinoIcons.doc,
  'AUDIO' => CupertinoIcons.mic,
  _ => CupertinoIcons.text_alignleft,
};
String _date(DateTime date) =>
    '${_month(date.month)} ${date.day}, ${date.year}';
String _month(int m) => const [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
][m - 1];
