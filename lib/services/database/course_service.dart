import 'package:hive_flutter/hive_flutter.dart';

import 'package:classpilot/models/assignment_model.dart';
import 'package:classpilot/models/course_model.dart';

class CourseService {
  Box get _coursesBox => Hive.box('courses');
  Box get _assignmentsBox => Hive.box('assignments');
  Box get _notesBox => Hive.box('notes');

  String _generateId() {
    return DateTime.now().microsecondsSinceEpoch.toString();
  }

  Future<void> createCourse(Course course) async {
    try {
      final id = course.id.isEmpty ? _generateId() : course.id;

      final data = course.toJson();
      data['id'] = id;

      await _coursesBox.put(id, data);
    } catch (error) {
      print('Error creating course: $error');
    }
  }

  Stream<List<Course>> get courses async* {
    yield getCoursesFromBox();

    yield* _coursesBox.watch().map((event) {
      return getCoursesFromBox();
    });
  }

  List<Course> getCoursesFromBox() {
    try {
      return _coursesBox.values.map((item) {
        return Course.fromJson(
          Map<String, dynamic>.from(item as Map),
        );
      }).toList();
    } catch (error) {
      print(error);
      return [];
    }
  }

  Future<Course?> getCourseById(String id) async {
    try {
      final data = _coursesBox.get(id);

      if (data == null) {
        return null;
      }

      return Course.fromJson(
        Map<String, dynamic>.from(data as Map),
      );
    } catch (error) {
      print(error);
      return null;
    }
  }

  Future<void> deleteCourse(String id) async {
    try {
      await _coursesBox.delete(id);

      final assignmentKeysToDelete = <dynamic>[];
      for (final key in _assignmentsBox.keys) {
        final data = _assignmentsBox.get(key);
        if (data is Map && data['courseId'] == id) {
          assignmentKeysToDelete.add(key);
        }
      }

      for (final key in assignmentKeysToDelete) {
        await _assignmentsBox.delete(key);
      }

      final noteKeysToDelete = <dynamic>[];
      for (final key in _notesBox.keys) {
        final data = _notesBox.get(key);
        if (data is Map && data['courseId'] == id) {
          noteKeysToDelete.add(key);
        }
      }

      for (final key in noteKeysToDelete) {
        await _notesBox.delete(key);
      }
    } catch (error) {
      print(error);
    }
  }

  Future<void> updateCourse(Course course) async {
    try {
      final data = course.toJson();

      if (course.id.isEmpty) {
        return;
      }

      await _coursesBox.put(course.id, data);
    } catch (e) {
      print(e);
    }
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

  Future<List<Course>> getCourses() async {
    return getCoursesFromBox();
  }
}