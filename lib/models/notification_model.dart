class NotificationModel {
  final String assignmentId;
  final String assignmentName;
  final String courseName;
  final String description;
  final DateTime dueDate;
  final String timePassed;

  NotificationModel({
    required this.assignmentId,
    required this.assignmentName,
    required this.courseName,
    required this.description,
    required this.dueDate,
    required this.timePassed,
  });

  Map<String, dynamic> toJson() {
    return {
      'assignmentId': assignmentId,
      'assignmentName': assignmentName,
      'courseName': courseName,
      'description': description,
      'dueDate': dueDate.toIso8601String(),
      'timePassed': timePassed,
    };
  }

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      assignmentId: json['assignmentId']?.toString() ?? '',
      assignmentName: json['assignmentName']?.toString() ?? '',
      courseName: json['courseName']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      dueDate: _parseDate(json['dueDate']),
      timePassed: json['timePassed']?.toString() ?? '',
    );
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
}