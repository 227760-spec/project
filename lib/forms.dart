import 'models/course.dart';
import 'models/note.dart';


final List<Course> courses = [
  Course(
    id: 'c1',
    name: 'Mobile App Development',
    code: 'CS401',
    instructor: 'Dr. Ahmad',
    description: 'Flutter course',
    color: 0xFF3F51B5,
  ),
  Course(
    id: 'c2',
    name: 'Object Oriented Programming',
    code: 'CS302',
    instructor: 'Dr. Sara',
    description: 'OOP concepts',
    color: 0xFF4CAF50,
  ),
  Course(
    id: 'c3',
    name: 'Data Structures',
    code: 'CS210',
    instructor: 'Dr. Omar',
    description: 'Arrays and Lists',
    color: 0xFFFF9800,
  ),
];

final List<Note> notes = [
  Note(
    id: 'n1',
    courseId: 'c1',
    title: 'Introduction to StatefulWidget',
    content: 'StatefulWidget has mutable state.',
    type: NoteType.lectureNote,
    createdAt: DateTime(2026, 11, 1),
    isBookmarked: true,
  ),
  Note(
    id: 'n2',
    courseId: 'c1',
    title: 'Project submission on December 10',
    content: 'Submit before 11:59 PM.',
    type: NoteType.importantDate,
    createdAt: DateTime(2026, 11, 5),
    eventDate: DateTime(2026, 12, 10),
    isBookmarked: true,
  ),
  Note(
    id: 'n3',
    courseId: 'c1',
    title: 'Next lecture will be online',
    content: 'Zoom link by email.',
    type: NoteType.announcement,
    createdAt: DateTime(2026, 11, 10),
  ),
  Note(
    id: 'n4',
    courseId: 'c2',
    title: 'Inheritance concept',
    content: 'Class inherits from another class.',
    type: NoteType.lectureNote,
    createdAt: DateTime(2026, 11, 2),
  ),
  Note(
    id: 'n5',
    courseId: 'c2',
    title: 'OOP project due December 20',
    content: 'Team of 3 members.',
    type: NoteType.importantDate,
    createdAt: DateTime(2026, 11, 6),
    eventDate: DateTime(2026, 12, 20),
  ),
];

int countNotesForCourse(String courseId) =>
    notes.where((n) => n.courseId == courseId).length;

List<Note> getNotesForCourse(String courseId) =>
    notes.where((n) => n.courseId == courseId).toList();

List<Note> searchNotes(String courseId, {String query = ''}) {
  final q = query.toLowerCase();
  return notes.where((n) {
    if (n.courseId != courseId) return false;
    if (q.isEmpty) return true;
    return n.title.toLowerCase().contains(q) ||
        n.content.toLowerCase().contains(q);
  }).toList();
}

List<Note> getImportantDates() {
  final list = notes
      .where((n) => n.type == NoteType.importantDate && n.eventDate != null)
      .toList();
  list.sort((a, b) => a.eventDate!.compareTo(b.eventDate!));
  return list;
}