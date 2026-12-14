enum NoteType {
  lectureNote,
  importantDate,
  announcement,
  resource,
  generalNote,
}

extension NoteTypeX on NoteType {
  String get label {
    switch (this) {
      case NoteType.lectureNote:
        return 'Lecture Note';
      case NoteType.importantDate:
        return 'Important Date';
      case NoteType.announcement:
        return 'Announcement';
      case NoteType.resource:
        return 'Resource';
      case NoteType.generalNote:
        return 'General Note';
    }
  }
}

class Note {
  final String id;
  final String courseId;
  String title;
  String content;
  NoteType type;
  final DateTime createdAt;
  DateTime? eventDate;
  bool isBookmarked;

  Note({
    required this.id,
    required this.courseId,
    required this.title,
    required this.content,
    required this.type,
    required this.createdAt,
    this.eventDate,
    this.isBookmarked = false,
  });
}