extension TimeStuff on DateTime {
  DateTime addAnHour() {
    return add(const Duration(hours: 1));
  }

  String timeAgo() {
    final Duration difference = DateTime.now().difference(this);

    if (difference.inSeconds < 60) {
      return '${difference.inSeconds} seconds ago';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks week${weeks > 1 ? 's' : ''} ago';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '$months month${months > 1 ? 's' : ''} ago';
    } else {
      final years = (difference.inDays / 365).floor();
      return '$years year${years > 1 ? 's' : ''} ago';
    }
  }

  // Time format (e.g., 11:30 AM or 23:30)
  String formatTime({bool is24HourFormat = false}) {
    final hour = is24HourFormat
        ? this.hour
        : (this.hour % 12 == 0 ? 12 : this.hour % 12);
    final minute = this.minute.toString().padLeft(2, '0');
    final period = this.hour >= 12 ? 'PM' : 'AM';

    return is24HourFormat ? '$hour:$minute' : '$hour:$minute $period';
  }

  // Date format (e.g., 20 Oct 2024)
  String formatDate() {
    final day = this.day.toString().padLeft(2, '0');
    final month = _monthToString(this.month);
    final year = this.year.toString();

    return '$day $month $year';
  }

  // Day format (e.g., Monday, Sunday)
  String formatDay() {
    final List<String> daysOfWeek = [
      'Sunday',
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
    ];
    return daysOfWeek[this.weekday % 7];
  }

  // Helper method to convert month number to string
  String _monthToString(int month) {
    const List<String> months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return months[month - 1];
  }

  // Method to format DateTime as "Month Year"
  String formatMonthYear() {
    final String month = _monthToString(this.month);
    final String year = this.year.toString();
    return '$month $year';
  }

  // Method to format DateTime as "Day Month Year, Time"
  String formatDateTime({bool is24HourFormat = false}) {
    final String date = formatDate();
    final String time = formatTime(is24HourFormat: is24HourFormat);
    return '$date, $time';
  }
}
