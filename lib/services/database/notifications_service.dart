import 'package:hive_flutter/hive_flutter.dart';

import 'package:classpilot/models/notification_model.dart';
import 'package:classpilot/services/database/assignment_service.dart';

class NotificationsService {
  Box get _notificationsBox => Hive.box('notifications');

  Future<void> storeOverdueAssignments() async {
    try {
      final assignmentsMap =
      await AssignmentService().getAssignmentsWithCourseName();

      for (final entry in assignmentsMap.entries) {
        final courseName = entry.key;
        final assignments = entry.value;

        for (final assignment in assignments) {
          if (assignment.id.isEmpty) {
            continue;
          }

          if (_notificationsBox.containsKey(assignment.id)) {
            continue;
          }

          if (DateTime.now().isAfter(assignment.dueDate)) {
            final notification = NotificationModel(
              assignmentId: assignment.id,
              assignmentName: assignment.name,
              courseName: courseName,
              description: assignment.description,
              dueDate: assignment.dueDate,
              timePassed: 'Overdue',
            );

            await _notificationsBox.put(
              assignment.id,
              notification.toJson(),
            );
          }
        }
      }
    } catch (error) {
      print(error);
    }
  }

  Future<List<NotificationModel>> getNotifications() async {
    try {
      return _notificationsBox.values.map((item) {
        return NotificationModel.fromJson(
          Map<String, dynamic>.from(item as Map),
        );
      }).toList();
    } catch (error) {
      print(error);
      return [];
    }
  }
}