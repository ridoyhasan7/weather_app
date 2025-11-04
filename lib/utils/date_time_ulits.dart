class DateTimeUtils {
  /// 🔹 Get current date in formatted string
  static String getCurrentDate() {
    final now = DateTime.now();
    final days = ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'];
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    
    return '${days[now.weekday % 7]}, ${now.day} ${months[now.month - 1]}';
  }

  /// 🔹 Format time string (e.g., "2024-01-26 14:00" -> "2 PM")
  static String formatTime(String? timeString) {
    if (timeString == null) return "--";
    
    try {
      final parts = timeString.split(' ');
      if (parts.length > 1) {
        final timePart = parts[1];
        final hourMin = timePart.split(':');
        if (hourMin.length > 1) {
          int hour = int.parse(hourMin[0]);
          String period = hour >= 12 ? 'PM' : 'AM';
          int displayHour = hour % 12;
          if (displayHour == 0) displayHour = 12;
          return '$displayHour $period';
        }
      }
      return timeString;
    } catch (e) {
      return timeString;
    }
  }

  /// 🔹 Get day name from date string (e.g., "2024-01-26" -> "Fri")
  static String getDayName(String? dateString) {
    if (dateString == null) return "--";
    
    final days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    try {
      final parts = dateString.split('-');
      if (parts.length == 3) {
        final year = int.parse(parts[0]);
        final month = int.parse(parts[1]);
        final day = int.parse(parts[2]);
        final date = DateTime(year, month, day);
        return days[date.weekday % 7];
      }
      return dateString;
    } catch (e) {
      return dateString;
    }
  }

  /// 🔹 Get time of day (Morning, Afternoon, Evening, Night)
  static String getTimeOfDay() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Morning';
    if (hour < 17) return 'Afternoon';
    if (hour < 21) return 'Evening';
    return 'Night';
  }

  /// 🔹 Check if time is today
  static bool isToday(String? dateString) {
    if (dateString == null) return false;
    
    try {
      final parts = dateString.split('-');
      if (parts.length == 3) {
        final year = int.parse(parts[0]);
        final month = int.parse(parts[1]);
        final day = int.parse(parts[2]);
        final date = DateTime(year, month, day);
        final now = DateTime.now();
        
        return date.year == now.year && 
               date.month == now.month && 
               date.day == now.day;
      }
      return false;
    } catch (e) {
      return false;
    }
  }
}