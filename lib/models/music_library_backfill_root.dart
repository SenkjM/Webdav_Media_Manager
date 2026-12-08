/// One network folder the music library may auto-scrape when auto-backfill is on.
///
/// Bound to the file source by its **name** (the library's only source
/// binding), never by the device-local account id.
class MusicLibraryBackfillRoot {
  const MusicLibraryBackfillRoot({
    required this.sourceName,
    required this.path,
  });

  final String sourceName;

  /// Remote folder path (e.g. `/Music`). Always normalized with a leading `/`.
  final String path;

  Map<String, dynamic> toJson() => {
        'sourceName': sourceName,
        'path': path,
      };

  /// Reads `sourceName`. Core's schema-v22 migration rewrote stored roots
  /// from the old `accountId` form; an entry without a name is unbound.
  factory MusicLibraryBackfillRoot.fromJson(Map<String, dynamic> json) {
    final rawPath = (json['path'] as String?)?.trim() ?? '/';
    return MusicLibraryBackfillRoot(
      sourceName: (json['sourceName'] as String?)?.trim() ?? '',
      path: _normalizePath(rawPath),
    );
  }

  static String _normalizePath(String path) {
    if (path.isEmpty || path == '/') return '/';
    var p = path.startsWith('/') ? path : '/$path';
    while (p.length > 1 && p.endsWith('/')) {
      p = p.substring(0, p.length - 1);
    }
    return p;
  }

  /// Stable identity for prefs dedupe.
  String get identityKey => '$sourceName|$path';

  @override
  bool operator ==(Object other) =>
      other is MusicLibraryBackfillRoot &&
      other.sourceName == sourceName &&
      other.path == path;

  @override
  int get hashCode => Object.hash(sourceName, path);
}
