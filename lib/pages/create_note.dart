import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import 'package:classpilot/models/note_model.dart';
import 'package:classpilot/services/database/note_service.dart';
import 'package:classpilot/widgets/sample_button.dart';
import 'package:classpilot/widgets/sample_input.dart';

class CreateNotePage extends StatefulWidget {
  final String courseId;

  const CreateNotePage({
    super.key,
    required this.courseId,
  });

  @override
  State<CreateNotePage> createState() => _CreateNotePageState();
}

class _CreateNotePageState extends State<CreateNotePage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _sectionController = TextEditingController();
  final TextEditingController _referencesController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();

  String? _selectedImagePath;

  Future<void> _selectImage() async {
    final pickedImage = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (pickedImage == null) {
      return;
    }

    final appDirectory = await getApplicationDocumentsDirectory();
    final imageDirectory = Directory('${appDirectory.path}/note_images');

    if (!await imageDirectory.exists()) {
      await imageDirectory.create(recursive: true);
    }

    final originalName = pickedImage.name;
    final fileName =
        '${DateTime.now().microsecondsSinceEpoch}_$originalName';
    final savedImage = await File(pickedImage.path).copy(
      '${imageDirectory.path}/$fileName',
    );

    if (!mounted) return;

    setState(() {
      _selectedImagePath = savedImage.path;
    });
  }

  Future<void> _submitForm() async {
    final String title = _titleController.text.trim();
    final String description = _descriptionController.text.trim();
    final String section = _sectionController.text.trim();
    final String references = _referencesController.text.trim();

    if (title.isEmpty || description.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter note title and description.'),
          duration: Duration(seconds: 1),
        ),
      );
      return;
    }

    try {
      final Note note = Note(
        id: '',
        title: title,
        description: description,
        section: section,
        references: references,
        imageUrl: _selectedImagePath,
      );

      await NoteService().createNote(
        widget.courseId,
        note,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Note added successfully!'),
          duration: Duration(seconds: 1),
        ),
      );

      await Future.delayed(const Duration(seconds: 1));

      if (!mounted) return;

      GoRouter.of(context).go('/');
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to add note!'),
          duration: Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _sectionController.dispose();
    _referencesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Note'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Add New Note For Your Course',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Fill in the details below to add a new text note for this course.',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 20),
              CourseInputField(
                controller: _titleController,
                labelText: 'Note Title',
              ),
              CourseInputField(
                controller: _descriptionController,
                labelText: 'Description',
              ),
              CourseInputField(
                controller: _sectionController,
                labelText: 'Section Name',
              ),
              CourseInputField(
                controller: _referencesController,
                labelText: 'Reference Books',
              ),
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 10),
              Text(
                'Note Image',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.secondary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              if (_selectedImagePath != null) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    File(_selectedImagePath!),
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _selectedImagePath!,
                  style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              OutlinedButton.icon(
                onPressed: _selectImage,
                icon: const Icon(Icons.image_outlined),
                label: Text(
                  _selectedImagePath == null
                      ? 'Choose Image'
                      : 'Change Image',
                ),
              ),
              const SizedBox(height: 20),
              CustomElevatedButton(
                onPressed: _submitForm,
                text: 'Submit Note',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
