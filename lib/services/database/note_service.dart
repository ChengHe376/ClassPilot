import 'package:hive_flutter/hive_flutter.dart';

import 'package:classpilot/models/note_model.dart';

class NoteService {
  Box get _notesBox => Hive.box('notes');
  Box get _coursesBox => Hive.box('courses');

  String _generateId() {
    return DateTime.now().microsecondsSinceEpoch.toString();
  }

  Future<void> createNote(String courseId, Note note) async {
    try {
      final id = note.id.isEmpty ? _generateId() : note.id;

      final data = note.toJson();
      data['id'] = id;
      data['courseId'] = courseId;

      await _notesBox.put(id, data);
    } catch (_) {
      rethrow;
    }
  }

  Stream<List<Note>> getNotes(String courseId) async* {
    yield _getNotesByCourseId(courseId);

    yield* _notesBox.watch().map((event) {
      return _getNotesByCourseId(courseId);
    });
  }

  List<Note> _getNotesByCourseId(String courseId) {
    try {
      return _notesBox.values
          .where((item) {
        final data = Map<String, dynamic>.from(item as Map);
        return data['courseId'] == courseId;
      })
          .map((item) {
        return Note.fromJson(
          Map<String, dynamic>.from(item as Map),
        );
      })
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> deleteNote(String noteId) async {
    try {
      await _notesBox.delete(noteId);
    } catch (_) {
      rethrow;
    }
  }

  Future<Map<String, List<Note>>> getNotesWithCourseName() async {
    try {
      final Map<String, List<Note>> notesMap = {};

      for (final courseItem in _coursesBox.values) {
        final course = Map<String, dynamic>.from(courseItem as Map);
        final courseId = course['id']?.toString() ?? '';
        final courseName = course['name']?.toString() ?? 'Unnamed Course';

        if (courseId.isEmpty) {
          continue;
        }

        notesMap[courseName] = _getNotesByCourseId(courseId);
      }

      return notesMap;
    } catch (_) {
      return {};
    }
  }
}
