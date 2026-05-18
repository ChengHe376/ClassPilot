import 'package:flutter/material.dart';

class Assignment {
  final String id;
  final String name;
  final String description;
  final String duration;
  final DateTime dueDate;
  final TimeOfDay dueTime;

  Assignment({
    required this.id,
    required this.name,
    required this.description,
    required this.duration,
    required this.dueDate,
    required this.dueTime,
  });

  factory Assignment.fromJson(Map<String, dynamic> data) {
    final parsedDueDate = _parseDate(data['dueDate']);

    return Assignment(
      id: data['id']?.toString() ?? '',
      name: data['name']?.toString() ?? '',
      description: data['description']?.toString() ?? '',
      duration: data['duration']?.toString() ?? '',
      dueDate: parsedDueDate,
      dueTime: _parseTime(data, parsedDueDate),
    );
  }

  Map<String, dynamic> toJson() {
    final combinedDueDate = DateTime(
      dueDate.year,
      dueDate.month,
      dueDate.day,
      dueTime.hour,
      dueTime.minute,
    );

    return {
      'id': id,
      'name': name,
      'description': description,
      'duration': duration,
      'dueDate': combinedDueDate.toIso8601String(),
      'dueTimeHour': dueTime.hour,
      'dueTimeMinute': dueTime.minute,
      'dueTime': '${dueTime.hour.toString().padLeft(2, '0')}:${dueTime.minute.toString().padLeft(2, '0')}',
    };
  }

  static DateTime _parseDate(dynamic value) {
    if (value is DateTime) {
      return value;
    }

    if (value is String) {
      return DateTime.tryParse(value) ?? DateTime.now();
    }

    return DateTime.now();
  }

  static TimeOfDay _parseTime(Map<String, dynamic> data, DateTime dueDate) {
    final hour = int.tryParse(data['dueTimeHour']?.toString() ?? '');
    final minute = int.tryParse(data['dueTimeMinute']?.toString() ?? '');

    if (hour != null &&
        minute != null &&
        hour >= 0 &&
        hour <= 23 &&
        minute >= 0 &&
        minute <= 59) {
      return TimeOfDay(hour: hour, minute: minute);
    }

    final dueTime = data['dueTime'];

    if (dueTime is String) {
      final parts = dueTime.split(':');

      if (parts.length >= 2) {
        final parsedHour = int.tryParse(parts[0]);
        final parsedMinute = int.tryParse(parts[1]);

        if (parsedHour != null &&
            parsedMinute != null &&
            parsedHour >= 0 &&
            parsedHour <= 23 &&
            parsedMinute >= 0 &&
            parsedMinute <= 59) {
          return TimeOfDay(
            hour: parsedHour,
            minute: parsedMinute,
          );
        }
      }
    }

    return TimeOfDay(
      hour: dueDate.hour,
      minute: dueDate.minute,
    );
  }
}