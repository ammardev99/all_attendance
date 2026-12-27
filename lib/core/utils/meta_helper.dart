// lib/core/utils/meta_helper.dart

/// Helpers to read/write runtime key-values inside `meta_json`.
/// `meta_json` is already a Map String, dynamic in Dart thanks to the converter,
/// so these are pure utility functions that return new maps (immutable style).
class MetaHelper {
  /// Read a typed value from `meta`. Returns null if missing or type mismatch.
  static T? read<T>(Map<String, dynamic> meta, String key) {
    final value = meta[key];
    if (value is T) return value;
    return null;
  }

  /// Returns a NEW map with [key] set to [value]. Original map untouched.
  static Map<String, dynamic> write(
    Map<String, dynamic> meta,
    String key,
    dynamic value,
  ) {
    return {...meta, key: value};
  }

  /// Returns a NEW map with [key] removed.
  static Map<String, dynamic> remove(Map<String, dynamic> meta, String key) {
    final copy = Map<String, dynamic>.from(meta);
    copy.remove(key);
    return copy;
  }

  /// True if [key] exists in [meta].
  static bool has(Map<String, dynamic> meta, String key) =>
      meta.containsKey(key);
}