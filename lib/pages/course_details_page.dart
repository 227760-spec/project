import 'package:flutter/material.dart';
import '../forms.dart';
import '../models/note.dart';
import 'add_note_page.dart';

class CourseDetailsPage extends StatefulWidget {
  final String courseId;
  const CourseDetailsPage({super.key, required this.courseId});

  @override
  State<CourseDetailsPage> createState() => _CourseDetailsPageState();
}

class _CourseDetailsPageState extends State<CourseDetailsPage> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final course = courses.firstWhere((c) => c.id == widget.courseId);
    final list = searchNotes(widget.courseId, query: _query);

    return Scaffold(
      appBar: AppBar(title: Text(course.name)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search notes...',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? const Center(child: Text('No notes found'))
                : ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (_, i) {
                      final n = list[i];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        child: ListTile(
                          title: Text(n.title),
                          subtitle: Text(n.type.label),
                          trailing: IconButton(
                            icon: Icon(
                              n.isBookmarked
                                  ? Icons.bookmark
                                  : Icons.bookmark_border,
                              color: n.isBookmarked ? Colors.amber : null,
                            ),
                            onPressed: () {
                              setState(() {
                                n.isBookmarked = !n.isBookmarked;
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddNotePage(courseId: widget.courseId),
            ),
          ).then((_) => setState(() {}));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}