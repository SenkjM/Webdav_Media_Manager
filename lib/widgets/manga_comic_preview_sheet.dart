// SPDX-License-Identifier: AGPL-3.0-or-later
import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../utils/cbz_range_zip.dart';
import '../widgets/meta_text.dart';

/// Result of the file-source CBZ preview sheet.
enum MangaComicPreviewAction {
  scrape,
  directRead,
  scrapeFallback,
}

class MangaComicPreviewResult {
  const MangaComicPreviewResult({
    required this.action,
    this.info,
    this.imageEntryNames = const [],
    this.coverBytes,
    this.rangeUnsupported = false,
    this.errorDetail,
  });

  final MangaComicPreviewAction action;
  final ComicInfoMeta? info;
  final List<String> imageEntryNames;
  final Uint8List? coverBytes;
  final bool rangeUnsupported;
  final String? errorDetail;
}

Future<MangaComicPreviewResult?> showMangaComicPreviewSheet({
  required BuildContext context,
  required String accountId,
  required String remotePath,
  required String fileName,
}) {
  return showModalBottomSheet<MangaComicPreviewResult>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (ctx) => _MangaComicPreviewBody(
      accountId: accountId,
      remotePath: remotePath,
      fileName: fileName,
    ),
  );
}

class _MangaComicPreviewBody extends StatefulWidget {
  const _MangaComicPreviewBody({
    required this.accountId,
    required this.remotePath,
    required this.fileName,
  });

  final String accountId;
  final String remotePath;
  final String fileName;

  @override
  State<_MangaComicPreviewBody> createState() => _MangaComicPreviewBodyState();
}

class _MangaComicPreviewBodyState extends State<_MangaComicPreviewBody> {
  bool _parsing = true;
  bool _pagesReady = false;
  bool _parseFinished = false;
  bool _rangeUnsupported = false;
  String? _error;
  ComicInfoMeta? _info;
  List<String> _imageNames = const [];
  Uint8List? _coverBytes;

  @override
  void initState() {
    super.initState();
    unawaited(_parse());
  }

  String get _fallbackTitle {
    final name = widget.fileName;
    final dot = name.lastIndexOf('.');
    return dot > 0 ? name.substring(0, dot) : name;
  }

  Future<void> _parse() async {
    try {
      final zip = CbzRangeZip(
        accountId: widget.accountId,
        remotePath: widget.remotePath,
      );
      await zip.open();
      if (!mounted) return;

      final images = zip.imageEntries;
      setState(() {
        _imageNames = [
          for (final e in images) e.name.replaceAll('\\', '/'),
        ];
        _pagesReady = images.isNotEmpty;
      });

      ComicInfoMeta? info;
      final comic = zip.findComicInfo();
      if (comic != null) {
        try {
          final xml = await zip.extractEntry(comic);
          info = ComicInfoMeta.parse(xml);
        } catch (_) {}
      }
      if (!mounted) return;

      Uint8List? cover;
      if (images.isNotEmpty) {
        try {
          final bytes = await zip.extractEntry(images.first);
          if (bytes.isNotEmpty) cover = bytes;
        } catch (_) {}
      }
      if (!mounted) return;
      setState(() {
        _info = info;
        _coverBytes = cover;
        _parsing = false;
        _parseFinished = true;
      });
    } on CbzRangeUnsupportedException catch (e) {
      if (!mounted) return;
      setState(() {
        _parsing = false;
        _parseFinished = true;
        _rangeUnsupported = true;
        _error = e.detail ?? e.toString();
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _parsing = false;
        _parseFinished = true;
        _error = e.toString();
      });
    }
  }

  void _popScrape() {
    if (_rangeUnsupported) {
      Navigator.pop(
        context,
        MangaComicPreviewResult(
          action: MangaComicPreviewAction.scrapeFallback,
          rangeUnsupported: true,
          errorDetail: _error,
        ),
      );
      return;
    }
    Navigator.pop(
      context,
      MangaComicPreviewResult(
        action: MangaComicPreviewAction.scrape,
        info: _info,
        imageEntryNames: _imageNames,
        coverBytes: _coverBytes,
      ),
    );
  }

  void _popDirectRead() {
    Navigator.pop(
      context,
      MangaComicPreviewResult(
        action: MangaComicPreviewAction.directRead,
        info: _info,
        imageEntryNames: _imageNames,
        coverBytes: _coverBytes,
        rangeUnsupported: _rangeUnsupported,
        errorDetail: _error,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final height = MediaQuery.of(context).size.height * 0.75;
    final title = (_info?.title != null && _info!.title!.isNotEmpty)
        ? _info!.title!
        : _fallbackTitle;
    // Scrape lights up only after a successful Range parse, or when the
    // server refused Range (the button then reads 下载后刮削 and enqueues
    // the whole-archive scrape). Any other preview failure keeps it gray.
    final scrapeEnabled =
        _rangeUnsupported || (_parseFinished && _error == null);
    // Pages from CD, or Range refused (reader offers full-cache).
    final directEnabled = _pagesReady || _rangeUnsupported;
    final scrapeLabel = _rangeUnsupported
        ? l10n.mangaDownloadThenScrape
        : l10n.taskKindScan;

    return SafeArea(
      child: SizedBox(
        height: height,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: scheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                children: [
                  AspectRatio(
                    aspectRatio: 3 / 4,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: ColoredBox(
                        color: scheme.surfaceContainerHighest,
                        child: _coverBytes != null
                            ? Image.memory(_coverBytes!, fit: BoxFit.contain)
                            : Center(
                                child: _parsing
                                    ? const CircularProgressIndicator()
                                    : Icon(
                                        Icons.menu_book_outlined,
                                        size: 48,
                                        color: scheme.outline,
                                      ),
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurface,
                    ),
                  ),
                  if (_info?.writer != null && _info!.writer!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        _info!.writer!,
                        style: TextStyle(color: scheme.outline),
                      ),
                    ),
                  if (_info?.series != null && _info!.series!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: MetaText(
                        '${l10n.mangaFieldSeries}: ${_info!.series!}',
                      ),
                    ),
                  if (_info?.volume != null && _info!.volume!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: MetaText(
                        '${l10n.mangaFieldVolume}: ${_info!.volume!}',
                      ),
                    ),
                  if (_info?.number != null && _info!.number!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: MetaText(
                        '${l10n.mangaFieldNumber}: ${_info!.number!}',
                      ),
                    ),
                  if (_pagesReady)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: MetaText(
                        l10n.mangaPreviewPageCount(_imageNames.length),
                      ),
                    ),
                  if (_parsing)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: MetaText(l10n.mangaComicPreviewParsing),
                    ),
                  if (_error != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        l10n.mangaComicPreviewFailed(_error!),
                        style: TextStyle(color: scheme.error),
                      ),
                    ),
                ],
              ),
            ),
            Divider(height: 1, color: scheme.outlineVariant),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: scrapeEnabled ? _popScrape : null,
                      icon: const Icon(Icons.travel_explore_outlined),
                      label: Text(scrapeLabel),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: directEnabled ? _popDirectRead : null,
                      icon: const Icon(Icons.menu_book),
                      label: Text(l10n.mangaDirectRead),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
