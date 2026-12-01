import '../l10n/generated/app_localizations.dart';
import '../widgets/trailing_dropdown.dart';
import '../utils/app_snack.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/video_settings.dart';
import '../services/settings_service.dart';
import '../utils/directory_walk.dart';

/// Video playback settings (WebDAV streaming parameters, gestures, background
/// playback & picture-in-picture). Reachable from the main Settings list.
class VideoSettingsScreen extends StatefulWidget {
  const VideoSettingsScreen({super.key});

  @override
  State<VideoSettingsScreen> createState() => _VideoSettingsScreenState();
}

class _VideoSettingsScreenState extends State<VideoSettingsScreen> {
  late double _bufferMb = SettingsService.defaultVideoBufferMb.toDouble();
  late double _readAheadSecs =
      SettingsService.defaultVideoReadAheadSeconds.toDouble();
  late double _lavfBufferKb =
      SettingsService.defaultVideoLavfBufferKb.toDouble();
  late final TextEditingController _depthController;
  late final TextEditingController _subtitleSubdirController;

  @override
  void initState() {
    super.initState();
    _depthController = TextEditingController();
    _subtitleSubdirController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final settings = context.read<SettingsService>();
      _bufferMb = settings.videoBufferSizeMb.toDouble();
      _readAheadSecs = settings.videoReadAheadSeconds.toDouble();
      _lavfBufferKb = settings.videoLavfBufferKb.toDouble();
      _depthController.text = '${settings.videoPlaylistMaxDepth}';
      _subtitleSubdirController.text = settings.videoSubtitleSubdir;
    });
  }

  @override
  void dispose() {
    _depthController.dispose();
    _subtitleSubdirController.dispose();
    super.dispose();
  }

  Future<void> _applySubtitleSubdir() async {
    final ok = await context.read<SettingsService>().setVideoSubtitleSubdir(
      _subtitleSubdirController.text,
    );
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    if (!ok) {
      AppSnack.show(context, l10n.videoSubtitleSubdirInvalid);
      return;
    }
    _subtitleSubdirController.text = context
        .read<SettingsService>()
        .videoSubtitleSubdir;
  }

  Future<void> _applyBuffer(int mb) async {
    await context.read<SettingsService>().setVideoBufferSizeMb(mb);
    if (!mounted) return;
    setState(
      () => _bufferMb = context
          .read<SettingsService>()
          .videoBufferSizeMb
          .toDouble(),
    );
    AppSnack.show(context, AppLocalizations.of(context)!.videoBufferSaved);
  }

  Future<void> _applyReadAhead(int seconds) async {
    await context.read<SettingsService>().setVideoReadAheadSeconds(seconds);
    if (!mounted) return;
    setState(
      () => _readAheadSecs = context
          .read<SettingsService>()
          .videoReadAheadSeconds
          .toDouble(),
    );
  }

  Future<void> _applyLavfBuffer(int kb) async {
    await context.read<SettingsService>().setVideoLavfBufferKb(kb);
    if (!mounted) return;
    setState(
      () => _lavfBufferKb = context
          .read<SettingsService>()
          .videoLavfBufferKb
          .toDouble(),
    );
  }

  Future<void> _applyDepth() async {
    final raw = int.tryParse(_depthController.text.trim());
    if (raw == null) return;
    await context.read<SettingsService>().setVideoPlaylistMaxDepth(raw);
    if (!mounted) return;
    _depthController.text =
        '${context.read<SettingsService>().videoPlaylistMaxDepth}';
  }

  /// 32 KB / 256 KB / 1 MB / 10 MB, so chips stay readable.
  String _lavfBufferLabel(int kb) {
    final clamped = SettingsService.minVideoLavfBufferKb > kb
        ? SettingsService.minVideoLavfBufferKb
        : kb;
    if (clamped < 1024) return '$clamped KB';
    final mb = clamped / 1024.0;
    return mb == mb.roundToDouble()
        ? '${mb.round()} MB'
        : '${mb.toStringAsFixed(1)} MB';
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsService>();

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.videoSettings)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            AppLocalizations.of(context)!.streamPlayback,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(height: 4),
          Text(
            AppLocalizations.of(context)!.videoStreamingHint,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.memory_outlined),
            title: Text(AppLocalizations.of(context)!.videoHardwareDecoding),
            subtitle: Text(
              AppLocalizations.of(context)!.videoHardwareDecodingHint,
            ),
            value: settings.videoHardwareDecoding,
            onChanged: (v) => settings.setVideoHardwareDecoding(v),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.account_tree_outlined),
            title: Text(AppLocalizations.of(context)!.scanSubdirectories),
            subtitle: Text(AppLocalizations.of(context)!.videoScanSubdirsHint),
            value: settings.videoScanSubdirs,
            onChanged: (v) => settings.setVideoScanSubdirs(v),
          ),
          if (settings.videoScanSubdirs) ...[
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.layers_outlined),
              title: Text(AppLocalizations.of(context)!.playlistMaxDepth),
              subtitle: Text(AppLocalizations.of(context)!.playlistMaxDepthHint),
            ),
            Row(
              children: [
                SizedBox(
                  width: 140,
                  child: TextField(
                    controller: _depthController,
                    enabled: settings.videoScanSubdirs,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      isDense: true,
                      labelText:
                          AppLocalizations.of(context)!.playlistMaxDepthInput,
                      border: const OutlineInputBorder(),
                    ),
                    onEditingComplete: _applyDepth,
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton.tonal(
                  onPressed: _applyDepth,
                  child: Text(AppLocalizations.of(context)!.apply),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '0–${WalkOptions.maxDepthClamp}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
          ],
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.storage_outlined),
            title: Text(AppLocalizations.of(context)!.videoBufferSize),
            subtitle: Text(
              AppLocalizations.of(context)!.videoBufferCurrent(
                settings.videoBufferSizeMb,
                SettingsService.maxVideoBufferMb,
                SettingsService.minVideoBufferMb,
              ),
            ),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final preset in SettingsService.videoBufferPresets)
                ChoiceChip(
                  label: Text('$preset MB'),
                  selected: settings.videoBufferSizeMb == preset,
                  onSelected: (_) {
                    setState(() => _bufferMb = preset.toDouble());
                    _applyBuffer(preset);
                  },
                ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Slider(
                  min: SettingsService.minVideoBufferMb.toDouble(),
                  max: SettingsService.maxVideoBufferMb.toDouble(),
                  divisions:
                      SettingsService.maxVideoBufferMb -
                      SettingsService.minVideoBufferMb,
                  value: _bufferMb.clamp(
                    SettingsService.minVideoBufferMb.toDouble(),
                    SettingsService.maxVideoBufferMb.toDouble(),
                  ),
                  label: '${_bufferMb.round()} MB',
                  onChanged: (v) => setState(() => _bufferMb = v),
                  onChangeEnd: (v) => _applyBuffer(v.round()),
                ),
              ),
              SizedBox(
                width: 72,
                child: Text(
                  '${_bufferMb.round()} MB',
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            AppLocalizations.of(context)!.videoReadAhead,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(height: 4),
          Text(
            AppLocalizations.of(context)!.videoReadAheadHint,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final preset in SettingsService.videoReadAheadPresets)
                ChoiceChip(
                  label: Text(
                    AppLocalizations.of(context)!.videoReadAheadValue(preset),
                  ),
                  selected: settings.videoReadAheadSeconds == preset,
                  onSelected: (_) {
                    setState(() => _readAheadSecs = preset.toDouble());
                    _applyReadAhead(preset);
                  },
                ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Slider(
                  min: SettingsService.minVideoReadAheadSeconds.toDouble(),
                  max: SettingsService.maxVideoReadAheadSeconds.toDouble(),
                  divisions:
                      SettingsService.maxVideoReadAheadSeconds -
                      SettingsService.minVideoReadAheadSeconds,
                  value: _readAheadSecs.clamp(
                    SettingsService.minVideoReadAheadSeconds.toDouble(),
                    SettingsService.maxVideoReadAheadSeconds.toDouble(),
                  ),
                  label: AppLocalizations.of(
                    context,
                  )!.videoReadAheadValue(_readAheadSecs.round()),
                  onChanged: (v) => setState(() => _readAheadSecs = v),
                  onChangeEnd: (v) => _applyReadAhead(v.round()),
                ),
              ),
              SizedBox(
                width: 56,
                child: Text(
                  AppLocalizations.of(
                    context,
                  )!.videoReadAheadValue(_readAheadSecs.round()),
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            AppLocalizations.of(context)!.videoLavfBuffer,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(height: 4),
          Text(
            AppLocalizations.of(context)!.videoLavfBufferHint,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final preset in SettingsService.videoLavfBufferPresets)
                ChoiceChip(
                  label: Text(_lavfBufferLabel(preset)),
                  selected: settings.videoLavfBufferKb == preset,
                  onSelected: (_) {
                    setState(() => _lavfBufferKb = preset.toDouble());
                    _applyLavfBuffer(preset);
                  },
                ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Slider(
                  min: SettingsService.minVideoLavfBufferKb.toDouble(),
                  max: SettingsService.maxVideoLavfBufferKb.toDouble(),
                  value: _lavfBufferKb.clamp(
                    SettingsService.minVideoLavfBufferKb.toDouble(),
                    SettingsService.maxVideoLavfBufferKb.toDouble(),
                  ),
                  label: _lavfBufferLabel(_lavfBufferKb.round()),
                  onChanged: (v) => setState(() => _lavfBufferKb = v),
                  onChangeEnd: (v) => _applyLavfBuffer(v.round()),
                ),
              ),
              SizedBox(
                width: 72,
                child: Text(
                  _lavfBufferLabel(_lavfBufferKb.round()),
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          const Divider(height: 40),
          Text(
            AppLocalizations.of(context)!.videoGestures,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(height: 8),
          _gestureTile(
            label: AppLocalizations.of(context)!.videoGestureLeftDoubleTap,
            value: settings.videoLeftDoubleTap,
            onChanged: (v) => settings.setVideoLeftDoubleTap(v),
          ),
          _gestureTile(
            label: AppLocalizations.of(context)!.videoGestureRightDoubleTap,
            value: settings.videoRightDoubleTap,
            onChanged: (v) => settings.setVideoRightDoubleTap(v),
          ),
          _gestureTile(
            label: AppLocalizations.of(context)!.videoGestureLongPress,
            value: settings.videoLongPress,
            onChanged: (v) => settings.setVideoLongPress(v),
          ),
          if (settings.videoLongPress == VideoGestureAction.toggleRate2x) ...[
            const SizedBox(height: 4),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.speed),
              title: Text(AppLocalizations.of(context)!.videoLongPressRate),
              subtitle: Text(
                AppLocalizations.of(context)!.videoLongPressCurrent(
                  settings.videoLongPressRate.toStringAsFixed(2),
                ),
              ),
            ),
            Wrap(
              spacing: 8,
              children: [
                for (final preset in SettingsService.videoLongPressRatePresets)
                  ChoiceChip(
                    label: Text('${preset.toStringAsFixed(2)}×'),
                    selected:
                        (settings.videoLongPressRate - preset).abs() < 0.001,
                    onSelected: (_) => settings.setVideoLongPressRate(preset),
                  ),
              ],
            ),
            Slider(
              value: settings.videoLongPressRate.clamp(
                SettingsService.minVideoRate,
                SettingsService.maxVideoRate,
              ),
              min: SettingsService.minVideoRate,
              max: SettingsService.maxVideoRate,
              divisions: SettingsService.videoRateDivisions,
              label: '${settings.videoLongPressRate.toStringAsFixed(2)}×',
              onChanged: (v) => settings.setVideoLongPressRate(v),
            ),
          ],
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.slow_motion_video),
            title: Text(AppLocalizations.of(context)!.videoDefaultRate),
            subtitle: Text(
              AppLocalizations.of(context)!.videoDefaultRateCurrent(
                SettingsService.maxVideoRate.toStringAsFixed(1),
                SettingsService.minVideoRate.toStringAsFixed(1),
                settings.videoLastRate.toStringAsFixed(2),
              ),
            ),
          ),
          Slider(
            value: settings.videoLastRate.clamp(
              SettingsService.minVideoRate,
              SettingsService.maxVideoRate,
            ),
            min: SettingsService.minVideoRate,
            max: SettingsService.maxVideoRate,
            divisions: SettingsService.videoRateDivisions,
            label: '${settings.videoLastRate.toStringAsFixed(2)}×',
            onChanged: (v) => settings.setVideoLastRate(v),
          ),
          const Divider(height: 40),
          Text(
            AppLocalizations.of(context)!.videoSubtitles,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(height: 4),
          Text(
            AppLocalizations.of(context)!.videoSubtitleHint,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.subtitles_outlined),
            title: Text(AppLocalizations.of(context)!.videoAutoSidecar),
            subtitle: Text(AppLocalizations.of(context)!.videoAutoSidecarHint),
            value: settings.videoAutoSubtitle,
            onChanged: (v) => settings.setVideoAutoSubtitle(v),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.folder_outlined),
            title: Text(AppLocalizations.of(context)!.videoSubtitleSubdir),
            subtitle: Text(
              AppLocalizations.of(context)!.videoSubtitleSubdirHint,
            ),
            value: settings.videoSubtitleSubdirEnabled,
            onChanged: (v) => settings.setVideoSubtitleSubdirEnabled(v),
          ),
          if (settings.videoSubtitleSubdirEnabled) ...[
            Text(
              AppLocalizations.of(context)!.videoSubtitleSubdirEmpty,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _subtitleSubdirController,
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: AppLocalizations.of(context)!
                          .videoSubtitleSubdirName,
                      border: const OutlineInputBorder(),
                    ),
                    onEditingComplete: _applySubtitleSubdir,
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton.tonal(
                  onPressed: _applySubtitleSubdir,
                  child: Text(AppLocalizations.of(context)!.apply),
                ),
              ],
            ),
          ],
          const SizedBox(height: 8),
          SegmentedButton<VideoSubtitlePosition>(
            showSelectedIcon: false,
            segments: [
              for (final p in VideoSubtitlePosition.values)
                ButtonSegment(
                  value: p,
                  label: Text(p.label(AppLocalizations.of(context)!)),
                ),
            ],
            selected: {settings.videoSubtitlePosition},
            onSelectionChanged: (sel) =>
                settings.setVideoSubtitlePosition(sel.first),
          ),
          if (settings.videoSubtitlePosition ==
              VideoSubtitlePosition.visible) ...[
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.format_size),
              title: Text(AppLocalizations.of(context)!.videoSubtitleSize),
              subtitle: Text(
                AppLocalizations.of(context)!.videoSubtitleSizeCurrent(
                  SettingsService.maxVideoSubtitleFontSize.toStringAsFixed(0),
                  SettingsService.minVideoSubtitleFontSize.toStringAsFixed(0),
                  settings.videoSubtitleFontSize.toStringAsFixed(0),
                ),
              ),
            ),
            Wrap(
              spacing: 8,
              children: [
                for (final preset
                    in SettingsService.videoSubtitleFontSizePresets)
                  ChoiceChip(
                    label: Text(preset.toStringAsFixed(0)),
                    selected:
                        (settings.videoSubtitleFontSize - preset).abs() < 0.001,
                    onSelected: (_) =>
                        settings.setVideoSubtitleFontSize(preset),
                  ),
              ],
            ),
            Slider(
              value: settings.videoSubtitleFontSize.clamp(
                SettingsService.minVideoSubtitleFontSize,
                SettingsService.maxVideoSubtitleFontSize,
              ),
              min: SettingsService.minVideoSubtitleFontSize,
              max: SettingsService.maxVideoSubtitleFontSize,
              divisions: 30,
              label: '${settings.videoSubtitleFontSize.toStringAsFixed(0)} sp',
              onChanged: (v) => settings.setVideoSubtitleFontSize(v),
            ),
          ],
          const Divider(height: 40),
          Text(
            AppLocalizations.of(context)!.videoPlaybackBehavior,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.headset_outlined),
            title: Text(AppLocalizations.of(context)!.videoBackgroundPlayback),
            subtitle: Text(
              AppLocalizations.of(context)!.videoBackgroundPlaybackHint,
            ),
            value: settings.videoBackgroundPlayback,
            onChanged: (v) => settings.setVideoBackgroundPlayback(v),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.picture_in_picture_alt_outlined),
            title: Text(AppLocalizations.of(context)!.videoPip),
            subtitle: Text(AppLocalizations.of(context)!.videoPipHint),
            value: settings.videoPipEnabled,
            onChanged: (v) => settings.setVideoPipEnabled(v),
          ),
        ],
      ),
    );
  }

  Widget _gestureTile({
    required String label,
    required VideoGestureAction value,
    required ValueChanged<VideoGestureAction> onChanged,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.touch_app_outlined),
      title: Text(label),
      trailing: TrailingDropdown<VideoGestureAction>(
        value: value,
        items: [
          for (final a in VideoGestureAction.values)
            DropdownMenuItem(
              value: a,
              child: Text(a.label(AppLocalizations.of(context)!)),
            ),
        ],
        onChanged: (v) {
          if (v != null) onChanged(v);
        },
      ),
    );
  }
}
