import 'package:flutter/material.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Courses', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Filter / Category Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ChoiceChip(label: const Text('All'), selected: true, onSelected: (val) {}),
                  const SizedBox(width: 8),
                  ChoiceChip(label: const Text('Mathematics'), selected: false, onSelected: (val) {}),
                  const SizedBox(width: 8),
                  ChoiceChip(label: const Text('Engineering'), selected: false, onSelected: (val) {}),
                  const SizedBox(width: 8),
                  ChoiceChip(label: const Text('Computer Science'), selected: false, onSelected: (val) {}),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Course List
            Expanded(
              child: ListView.separated(
                itemCount: 4,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final courses = ['Mathematics I', 'Digital Logic Design', 'Physics II', 'Programming Basics'];
                  final codes = ['MATH101', 'ENG201', 'PHYS102', 'CS101'];
                  return Card(
                    elevation: 1,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.tertiaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.menu_book, color: Theme.of(context).colorScheme.tertiary),
                      ),
                      title: Text(courses[index], style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(codes[index]),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        // TODO: Navigate to Course Details
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
