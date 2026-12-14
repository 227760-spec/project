class Course {
  final String id;
  String name;
  String code;
  String instructor;
  String description;
  int color;

  Course({
    required this.id,
    required this.name,
    required this.code,
    required this.instructor,
    this.description = '',
    this.color = 0xFF3F51B5,
  });
}