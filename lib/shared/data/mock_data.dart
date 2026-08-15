class MockData {
  static const List<Map<String, dynamic>> courses = [
    {
      'id': '1',
      'title': 'Digital Logic Design',
      'category': 'Engineering',
      'resourcesCount': 12,
      'progress': 0.72,
    },
    {
      'id': '2',
      'title': 'Physics II',
      'category': 'Science',
      'resourcesCount': 8,
      'progress': 0.0,
    },
    {
      'id': '3',
      'title': 'Programming Basics',
      'category': 'Computer Science',
      'resourcesCount': 15,
      'progress': 0.25,
    },
  ];

  static const List<Map<String, dynamic>> recentResources = [
    {
      'title': 'Boolean Algebra Basics',
      'course': 'Digital Logic Design',
      'type': 'Lecture Note',
      'time': '2 hours ago',
      'icon': 'note',
    },
    {
      'title': 'Karnaugh Map Simplification',
      'course': 'Digital Logic Design',
      'type': 'Video',
      'time': 'Yesterday',
      'icon': 'video',
    },
  ];
}
