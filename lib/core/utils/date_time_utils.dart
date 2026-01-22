class DateTimeUtils {
  static String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  static String formatTime(String time24h) {
    try {
      final timeParts = time24h.split(':');
      final hour = int.parse(timeParts[0]);
      final minute = timeParts[1];
      final period = hour >= 12 ? 'PM' : 'AM';
      final hour12 = hour % 12 == 0 ? 12 : hour % 12;
      return '$hour12:$minute $period';
    } catch (e) {
      return time24h;
    }
  }

  static String formatDateTime(DateTime dateTime) {
    return '${formatDate(dateTime)} ${formatTime(dateTime.hour.toString().padLeft(2, '0') + ':' + dateTime.minute.toString().padLeft(2, '0'))}';
  }

  static String formatToShortDay(DateTime date) {
    final days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    return days[date.weekday % 7];
  }

  static DateTime getDateWithoutTime(DateTime dateTime) {
    return DateTime(dateTime.year, dateTime.month, dateTime.day);
  }

  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  static DateTime addDays(DateTime date, int days) {
    return date.add(Duration(days: days));
  }

  static DateTime subtractDays(DateTime date, int days) {
    return date.subtract(Duration(days: days));
  }

  static List<DateTime> getNextDays(DateTime fromDate, int count) {
    List<DateTime> days = [];
    for (int i = 0; i < count; i++) {
      days.add(addDays(fromDate, i));
    }
    return days;
  }

  static String formatMovieRuntime(String runtime) {
    try {
      final minutes = int.tryParse(runtime.replaceAll(' min', ''));
      if (minutes != null) {
        final hours = minutes ~/ 60;
        final remainingMinutes = minutes % 60;
        if (hours > 0) {
          return '${hours}h ${remainingMinutes}m';
        } else {
          return '${remainingMinutes}m';
        }
      }
      return runtime;
    } catch (e) {
      return runtime;
    }
  }

  static List<String> getAvailableTimes() {
    return ['10:00', '13:00', '16:00', '18:00', '20:30', '22:00'];
  }

  static List<String> getAvailableRows() {
    return ['Row A', 'Row B', 'Row C', 'Row D', 'Row E', 'Row F'];
  }
}
