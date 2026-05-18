class Note {
  final String id;
  final String title;
  final String description;
  final String section;
  final String references;
  final String? imageUrl;

  Note({
    required this.id,
    required this.title,
    required this.description,
    required this.section,
    required this.references,
    this.imageUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'section': section,
      'references': references,
      'imageUrl': imageUrl,
    };
  }

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      section: json['section']?.toString() ?? '',
      references: json['references']?.toString() ?? '',
      imageUrl: json['imageUrl']?.toString(),
    );
  }
}
