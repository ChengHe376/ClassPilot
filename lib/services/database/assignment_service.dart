import 'package:hive_flutter/hive_flutter.dart';

import 'package:classpilot/models/assignment_model.dart';

class AssignmentService {
  Box get _assignmentsBox => Hive.box('assignments');
  Box get _coursesBox => Hive.box('courses');

  String _generateId() {
    return DateTime.now().microsecondsSinceEpoch.toString();
  }

  Future<void> createAssignment(String courseId, Assignment assignment) async {
    try {
      final id = assignment.id.isEmpty ? _generateId() : assignment.id;

      final data = assignment.toJson();
      data['id'] = id;
      data['courseId'] = courseId;

      await _assignmentsBox.put(id, data);
    } catch (error) {
      print(error);
    }
  }

  Stream<List<Assignment>> getAssignments(String courseId) async* {
    yield _getAssignmentsByCourseId(courseId);

    yield* _assignmentsBox.watch().map((event) {
      return _getAssignmentsByCourseId(courseId);
    });
  }

  List<Assignment> _getAssignmentsByCourseId(String courseId) {
    try {
      final assignments = _assignmentsBox.values
          .where((item) {
        final data = Map<String, dynamic>.from(item as Map);
        return data['courseId'] == courseId;
      })
          .map((item) {
        return Assignment.fromJson(
          Map<String, dynamic>.from(item as Map),
        );
      })
          .toList();

      assignments.sort((a, b) => a.dueDate.compareTo(b.dueDate));

      return assignments;
    } catch (error) {
      print(error);
      return [];
    }
  }

  Future<Assignment?> getAssignmentById(
      String courseId,
      String assignmentId,
      ) async {
    try {
      final data = _assignmentsBox.get(assignmentId);

      if (data == null) {
        return null;
      }

      final map = Map<String, dynamic>.from(data as Map);

      if (map['courseId'] != courseId) {
        return null;
      }

      return Assignment.fromJson(map);
    } catch (error) {
      print(error);
      return null;
    }
  }

  Future<void> deleteAssignment(String assignmentId) async {
    try {
      await _assignmentsBox.delete(assignmentId);

      if (Hive.isBoxOpen('notifications')) {
        await Hive.box('notifications').delete(assignmentId);
      }
    } catch (error) {
      print(error);
    }
  }

  Future<Map<String, List<Assignment>>> getAssignmentsWithCourseName() async {
    try {
      final Map<String, List<Assignment>> assignmentsMap = {};

      for (final courseItem in _coursesBox.values) {
        final course = Map<String, dynamic>.from(courseItem as Map);
        final courseId = course['id']?.toString() ?? '';
        final courseName = course['name']?.toString() ?? 'Unnamed Course';

        if (courseId.isEmpty) {
          continue;
        }

        assignmentsMap[courseName] = _getAssignmentsByCourseId(courseId);
      }

      return assignmentsMap;
    } catch (error) {
      print(error);
      return {};
    }
  }
}
