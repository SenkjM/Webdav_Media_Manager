/// Budget of the in-process Rust proxy byte-range cache.
///
/// The cache is process-wide (all accounts/videos share one LRU budget), so
/// this is the single memory knob for proxied playback. Values are megabytes;
/// the slider range is [minMb]..[maxMb] and the chips offer [presets].
abstract final class ProxyCacheSettings {
  static const int minMb = 64;
  static const int maxMb = 8192;
  static const int defaultMb = 1024;

  /// Preset chips next to the slider.
  static const List<int> presets = [256, 512, 1024, 2048, 4096];

  /// Bytes handed to `wdmm_proxy_cache_set_budget`.
  static int bytesFor(int mb) => clampMb(mb) * 1024 * 1024;

  static int clampMb(int mb) {
    if (mb < minMb) return minMb;
    if (mb > maxMb) return maxMb;
    return mb;
  }
}
