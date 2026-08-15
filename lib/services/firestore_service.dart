import 'package:flutter_riverpod/flutter_riverpod.dart';

// This is a placeholder for Cloud Firestore Service
class FirestoreService {
  Future<List<Map<String, dynamic>>> getCourses() async {
    // TODO: Implement Firestore fetching
    return [
      {'id': '1', 'title': 'Mathematics I', 'category': 'Mathematics'},
      {'id': '2', 'title': 'Digital Logic Design', 'category': 'Digital Logic'},
    ];
  }
}

final firestoreServiceProvider = Provider<FirestoreService>((ref) {
  return FirestoreService();
});
