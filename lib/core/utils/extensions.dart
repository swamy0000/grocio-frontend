extension DateTimeExtension on DateTime {
  bool isToday() {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool isYesterday() {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  String toFormattedDate() {
    return '$day/$month/$year';
  }

  String toFormattedDateTime() {
    return '$day/$month/$year ${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }

  String toTimeAgo() {
    final now = DateTime.now();
    final difference = now.difference(this);

    if (difference.inDays > 1) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inHours > 1) {
      return '${difference.inHours} hours ago';
    } else if (difference.inHours == 1) {
      return '1 hour ago';
    } else if (difference.inMinutes > 1) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inMinutes == 1) {
      return '1 minute ago';
    } else {
      return 'Just now';
    }
  }
}

extension StringExtension on String {
  DateTime toDateTime() {
    return DateTime.parse(this);
  }

  String toTitleCase() {
    return split(' ')
        .map((word) {
          if (word.isEmpty) return word;
          return '${word[0].toUpperCase()}${word.substring(1)}';
        })
        .join(' ');
  }

  bool get isEmpty => this == '';

  bool get isNotEmpty => this != '';
}

extension NumExtension on num {
  String toCurrencyFormat() {
    return '\₹${toStringAsFixed(2)}';
  }

  String toPercentage({int decimals = 0}) {
    return '${toStringAsFixed(decimals)}%';
  }
}

extension ListExtension<T> on List<T> {
  T? getOrNull(int index) {
    if (index >= 0 && index < length) {
      return this[index];
    }
    return null;
  }

  List<T> removeDuplicates() {
    return toSet().toList();
  }
}
