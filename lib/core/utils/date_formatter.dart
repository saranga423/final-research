import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();

  /// Example: 2026-02-28
  static String yyyyMmDd(DateTime dt) {
    return DateFormat('yyyy-MM-dd').format(dt);
  }

  /// Example: 28 Feb 2026
  static String ddMmmYyyy(DateTime dt) {
    return DateFormat('dd MMM yyyy').format(dt);
  }

  /// Example: 28 Feb 2026, 09:15 AM
  static String ddMmmYyyyHhMm(DateTime dt) {
    return DateFormat('dd MMM yyyy, hh:mm a').format(dt);
  }

  /// Example: 09:15 AM
  static String hhMmAmPm(DateTime dt) {
    return DateFormat('hh:mm a').format(dt);
  }

  /// Example: 2026-02-28T09:15:00Z (UTC)
  static String isoUtc(DateTime dt) {
    return dt.toUtc().toIso8601String();
  }

  /// Example: "Just now", "5m ago", "2h ago", "3d ago"
  static String timeAgo(DateTime dt, {DateTime? now}) {
    final current = now ?? DateTime.now();
    final diff = current.difference(dt);

    if (diff.inSeconds < 10) return "Just now";
    if (diff.inMinutes < 1) return "${diff.inSeconds}s ago";
    if (diff.inHours < 1) return "${diff.inMinutes}m ago";
    if (diff.inDays < 1) return "${diff.inHours}h ago";
    if (diff.inDays < 30) return "${diff.inDays}d ago";

    // fallback for older timestamps
    return ddMmmYyyy(dt);
  }

  /// Safe parser for ISO timestamps. Returns null if invalid.
  static DateTime? tryParseIso(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    try {
      return DateTime.parse(value);
    } catch (_) {
      return null;
    }
  }
}
