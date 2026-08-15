class MockData {
  static const List<Map<String, dynamic>> users = [
    {
      'id': 'u1',
      'name': 'Abebe Bikila',
      'email': 'abebe@example.com',
      'points': 1250,
      'academicLevel': 'University',
      'institution': 'Addis Ababa University',
    }
  ];

  static const List<String> categories = [
    'All',
    'Mathematics',
    'Computer Science',
    'Physics',
    'Engineering',
  ];

  static const List<Map<String, dynamic>> rewards = [
    {
      'id': 'r1',
      'title': 'Starter',
      'description': 'Completed first course',
      'pointsRequired': 100,
      'badge': 'starter_badge',
    },
    {
      'id': 'r2',
      'title': 'Learner',
      'description': 'Completed 5 courses',
      'pointsRequired': 500,
      'badge': 'learner_badge',
    },
    {
      'id': 'r3',
      'title': 'Scholar',
      'description': 'Completed 10 courses',
      'pointsRequired': 1000,
      'badge': 'scholar_badge',
    },
    {
      'id': 'r4',
      'title': 'Master',
      'description': 'Completed 20 courses',
      'pointsRequired': 2000,
      'badge': 'master_badge',
    },
  ];

  static const List<Map<String, dynamic>> userProgress = [
    {
      'userId': 'u1',
      'courseId': 'c1',
      'progress': 0.65,
      'updatedAt': '2023-10-25T10:00:00Z',
    },
    {
      'userId': 'u1',
      'courseId': 'c2',
      'progress': 0.20,
      'updatedAt': '2023-10-24T14:30:00Z',
    },
  ];

  static const List<Map<String, dynamic>> courses = [
    {
      'id': 'c1',
      'title': 'Introduction to Calculus',
      'category': 'Mathematics',
      'description': 'Learn the basics of limits, derivatives, and integrals.',
      'resources': [
        {
          'id': 'res1',
          'title': 'Chapter 1 Notes',
          'type': 'pdf',
          'size': '2.5 MB',
          'createdAt': 'Oct 20, 2023',
          'author': 'Dr. Kebede',
        },
        {
          'id': 'res2',
          'title': 'Limits Video Tutorial',
          'type': 'video',
          'duration': '15:20',
          'createdAt': 'Oct 22, 2023',
          'author': 'Math Explained',
        },
      ],
    },
    {
      'id': 'c2',
      'title': 'Data Structures & Algorithms',
      'category': 'Computer Science',
      'description': 'Fundamental concepts of organizing and manipulating data efficiently.',
      'resources': [
        {
          'id': 'res3',
          'title': 'Arrays and Linked Lists',
          'type': 'video',
          'duration': '22:15',
          'createdAt': 'Oct 15, 2023',
          'author': 'Tech Academy',
        }
      ],
    },
    {
      'id': 'c3',
      'title': 'Digital Logic Design',
      'category': 'Engineering',
      'description': 'Boolean algebra, logic gates, and combinational circuits.',
      'resources': [],
    }
  ];
}
