import 'package:intl/intl.dart';

class DateFormatter {
  // Format: "Kamis, 13 Feb 2026"
  static String formatFullDate(DateTime date) {
    final dayNames = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];
    final monthNames = [
      'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
      'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'
    ];
    
    final dayName = dayNames[date.weekday - 1];
    final monthName = monthNames[date.month - 1];
    
    return '$dayName, ${date.day} $monthName ${date.year}';
  }
  
  // Format: "13 Februari 2026"
  static String formatLongDate(DateTime date) {
    final monthNames = [
      'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    
    final monthName = monthNames[date.month - 1];
    return '${date.day} $monthName ${date.year}';
  }
  
  // Format: "13 Feb 2026"
  static String formatShortDate(DateTime date) {
    final monthNames = [
      'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
      'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'
    ];
    
    final monthName = monthNames[date.month - 1];
    return '${date.day} $monthName ${date.year}';
  }
  
  // Format: "13/02/2026"
  static String formatNumericDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }
  
  // Format: "17:45"
  static String formatTime(DateTime date) {
    return DateFormat('HH:mm').format(date);
  }
  
  // Format: "Kamis, 13 Feb 2026 17:45"
  static String formatFullDateTime(DateTime date) {
    return '${formatFullDate(date)} ${formatTime(date)}';
  }
  
  // Parse string date "2026-02-13" to DateTime
  static DateTime? parseDate(String dateStr) {
    try {
      return DateTime.parse(dateStr);
    } catch (e) {
      return null;
    }
  }
  
  // Format relative time: "Hari ini", "Kemarin", "2 hari lalu"
  static String formatRelativeDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final compareDate = DateTime(date.year, date.month, date.day);
    
    final difference = today.difference(compareDate).inDays;
    
    if (difference == 0) {
      return 'Hari ini';
    } else if (difference == 1) {
      return 'Kemarin';
    } else if (difference < 7) {
      return '$difference hari lalu';
    } else {
      return formatShortDate(date);
    }
  }
}
