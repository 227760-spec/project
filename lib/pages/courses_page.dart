import 'package:flutter/material.dart';
import '../forms.dart';
import 'add_course_page.dart';
import 'course_details_page.dart';

class CoursesPage extends StatefulWidget {
  const CoursesPage({super.key});

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Courses')),
      body: ListView.builder(
        itemCount: courses.length,
        itemBuilder: (_, i) {
          final c = courses[i];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Color(c.color),
              child: Text(
                c.code.isNotEmpty ? c.code[0] : '?',
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(c.name),
            subtitle: Text('${c.code} • ${countNotesForCourse(c.id)} notes'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CourseDetailsPage(courseId: c.id),
                ),
              ).then((_) => setState(() {}));
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddCoursePage()),
          ).then((_) => setState(() {}));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}