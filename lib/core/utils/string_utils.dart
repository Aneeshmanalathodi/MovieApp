class StringUtils {
  static bool isNullOrEmpty(String? str) {
    return str == null || str.isEmpty;
  }

  static bool isNotNullOrEmpty(String? str) {
    return !isNullOrEmpty(str);
  }

  static String truncateWithEllipsis(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  static String getInitials(String name) {
    if (isNullOrEmpty(name)) return '';
    List<String> nameParts = name.trim().split(' ');
    if (nameParts.length == 1) {
      return nameParts[0][0].toUpperCase();
    } else {
      return (nameParts[0][0] + nameParts[1][0]).toUpperCase();
    }
  }

  static String formatCurrency(double amount) {
    return '\$${amount.toStringAsFixed(2)}';
  }

  static String extractYearFromDate(String dateString) {
    if (isNullOrEmpty(dateString) || dateString.length < 4) return '';
    try {
      return dateString.substring(0, 4);
    } catch (e) {
      return '';
    }
  }

  static String formatSeats(List<String> seats) {
    if (seats.isEmpty) return '';
    if (seats.length == 1) return seats[0];

    // Sort seats numerically if they're numbers
    try {
      seats.sort((a, b) => int.parse(a).compareTo(int.parse(b)));
    } catch (e) {
      seats.sort();
    }

    return seats.join(', ');
  }

  static String generateBookingId() {
    final now = DateTime.now();
    final timestamp = now.millisecondsSinceEpoch;
    final random = timestamp % 10000;
    return 'BK${timestamp.toString().substring(5)}$random';
  }

  static String getPlaceholderPoster() {
    return 'https://via.placeholder.com/300x450/cccccc/333333?text=No+Poster';
  }
}
