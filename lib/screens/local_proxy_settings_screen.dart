import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/generated/app_localizations.dart';
import '../models/proxy_cache_settings.dart';
import '../services/rust_core_service.dart';
import '../services/settings_service.dart';
import '../utils/app_snack.dart';

/// Local proxy byte-cache settings: memory budget and the live usage counters.
///
/// The cache itself lives in the Rust core (`wdmm_proxy_cache_*`); this screen
/// only persists the budget and shows/clears it. Video playback that goes
/// through the in-process proxy reads from this cache, so a larger budget means
/// fewer upstream refetches after a seek.
class LocalProxySettingsScreen extends StatefulWidget {
  const LocalProxySettingsScreen({super.key});

  @override
  State<LocalProxySettingsScreen> createState() =>
      _LocalProxySettingsScreenState();
}

class _LocalProxySettingsScreenState extends State<LocalProxySettingsScreen> {
  late double _mb;
  int? _usedBytes;
  int? _budgetBytes;
  Timer? _refresh;

  @override
  void initState() {
    super.initState();
    _mb = context.read<SettingsService>().proxyCacheMb.toDouble();
    _refreshUsage();
    _refresh = Timer.periodic(
      const Duration(seconds: 3),
      (_) => _refreshUsage(),
    );
  }

  @override
  void dispose() {
    _refresh?.cancel();
    super.dispose();
  }

  void _refreshUsage() {
    final raw = RustCoreService.proxyCacheStats();
    if (raw == null) return;
    try {
      final json = jsonDecode(raw) as Map<String, Object?>;
      final used = (json['bytes'] as num?)?.toInt();
      final budget = (json['budget'] as num?)?.toInt();
      if (!mounted) return;
      setState(() {
        _usedBytes = used;
        _budgetBytes = budget;
      });
    } catch (_) {
      // Stats are diagnostic only; a malformed reply must not break settings.
    }
  }

  Future<void> _apply(int mb) async {
    await context.read<SettingsService>().setProxyCacheMb(
      ProxyCacheSettings.clampMb(mb),
    );
    _refreshUsage();
  }

  Future<void> _clear() async {
    RustCoreService.proxyCacheClear();
    _refreshUsage();
    if (!mounted) return;
    AppSnack.show(context, AppLocalizations.of(context)!.localProxyCleared);
  }

  static String _mbText(int? bytes) {
    if (bytes == null) return '—';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(0)} MB';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.watch<SettingsService>();
    return Scaffold(
      appBar: AppBar(title: Text(l10n.localProxyTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(
            l10n.localProxySubtitle,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: settings.proxyDirectLinkVideoEnabled,
            title: Text(l10n.localProxyDirectVideo),
            subtitle: Text(l10n.localProxyDirectVideoHint),
            onChanged: (enabled) =>
                context.read<SettingsService>().setProxyDirectLinkVideoEnabled(
                  enabled,
                ),
          ),
          const Divider(height: 24),
          Text(
            l10n.localProxyCacheSize,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            l10n.localProxyCacheCurrent(
              settings.proxyCacheMb,
              SettingsService.maxProxyCacheMb,
              SettingsService.minProxyCacheMb,
            ),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final preset in SettingsService.proxyCachePresets)
                ChoiceChip(
                  label: Text('$preset MB'),
                  selected: settings.proxyCacheMb == preset,
                  onSelected: (_) {
                    setState(() => _mb = preset.toDouble());
                    _apply(preset);
                  },
                ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Slider(
                  min: SettingsService.minProxyCacheMb.toDouble(),
                  max: SettingsService.maxProxyCacheMb.toDouble(),
                  divisions:
                      SettingsService.maxProxyCacheMb -
                      SettingsService.minProxyCacheMb,
                  value: _mb.clamp(
                    SettingsService.minProxyCacheMb.toDouble(),
                    SettingsService.maxProxyCacheMb.toDouble(),
                  ),
                  label: '${_mb.round()} MB',
                  onChanged: (v) => setState(() => _mb = v),
                  onChangeEnd: (v) => _apply(v.round()),
                ),
              ),
              SizedBox(
                width: 72,
                child: Text(
                  '${_mb.round()} MB',
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            l10n.localProxyCacheHint,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const Divider(height: 32),
          Text(
            l10n.localProxyUsage(
              _mbText(_usedBytes),
              _mbText(_budgetBytes ?? settings.proxyCacheMb * 1024 * 1024),
            ),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _clear,
            icon: const Icon(Icons.delete_sweep_outlined),
            label: Text(l10n.localProxyClear),
          ),
        ],
      ),
    );
  }
}
