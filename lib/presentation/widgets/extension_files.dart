import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;

extension FileNameCleaner on String {
  /// Removes `image_picker_` prefix, shortens the base name, and keeps extension.
  String shortenFileName({int maxLength = 15}) {
    if (isEmpty) return this;

    final ext = p.extension(this);
    String nameWithoutExt = p.basenameWithoutExtension(this);

    /// Remove prefix if exists
    if (nameWithoutExt.startsWith("image_picker_")) {
      nameWithoutExt = nameWithoutExt.replaceFirst("image_picker_", "");
    }

    /// Shorten if too long
    if (nameWithoutExt.length > maxLength) {
      nameWithoutExt = "${nameWithoutExt.substring(0, maxLength)}...";
    }

    return "$nameWithoutExt$ext";
  }
}

extension DateTimeFormatter on DateTime {
  /// Format DateTime to readable string
  String formatDateOfBirth({String pattern = "dd MMM yyyy", bool isUtc = false}) {
    final date = isUtc ? toUtc() : this;
    return DateFormat(pattern,'en').format(date);
  }

  /// Convert DateTime to ISO string for API
  String toApiDataTime({bool useUtc = true}) {
    return useUtc ? toUtc().toIso8601String() : toIso8601String();
  }

  String toApiDate({bool useUtc = false}) {
    final date = useUtc ? toUtc() : toLocal();
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();
    return '$year-$month-${day}T00:00:00.000Z';
  }


  String toFormattedDateTimeWithPm() {
    final datePart = DateFormat("d MMMM, y").format(this);
    final hour = this.hour.toString().padLeft(2, '0');
    final minute = this.minute.toString().padLeft(2, '0');
    final meridiem = this.hour >= 12 ? "Pm" : "Am"; // Custom format

    return "$datePart - $hour:$minute$meridiem";
  }
}

extension StringDateTimeFormatter on String {
  /// Converts UTC datetime string to local 12-hour time
  String formatTimeToChat() {
    try {
      DateTime dateTime = DateTime.parse(this).toLocal();
      return DateFormat.jm('en').format(dateTime);
    } catch (e) {
      return this;
    }
  }
}
