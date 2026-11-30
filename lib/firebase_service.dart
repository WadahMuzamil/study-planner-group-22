import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  FirebaseService._();

  static final FirebaseService instance = FirebaseService._();

  final CollectionReference<Map<String, dynamic>> _goals = FirebaseFirestore
      .instance
      .collection('goals');

  // Transfer existing SQLite goals only if Firestore is empty.
  Future<void> migrateLocalGoals(List<Map<String, dynamic>> localGoals) async {
    final snapshot = await _goals.limit(1).get();

    if (snapshot.docs.isNotEmpty || localGoals.isEmpty) {
      return;
    }

    final batch = FirebaseFirestore.instance.batch();

    for (final goal in localGoals) {
      final document = _goals.doc();

      batch.set(document, {
        'subject': goal['subject'],
        'hours': goal['hours'],
        'done': goal['done'] == true,
      });
    }

    await batch.commit();
  }

  // Read all goals from Firestore.
  Future<List<Map<String, dynamic>>> getGoals() async {
    final snapshot = await _goals.get();

    return snapshot.docs.map((document) {
      return {'id': document.id, ...document.data()};
    }).toList();
  }

  // Add a new goal.
  Future<String> insertGoal(Map<String, dynamic> goal) async {
    final document = await _goals.add({
      'subject': goal['subject'],
      'hours': goal['hours'],
      'done': goal['done'] == true,
    });

    return document.id;
  }

  // Update completion status.
  Future<void> updateGoal(String id, bool done) async {
    await _goals.doc(id).update({'done': done});
  }

  // Delete a goal.
  Future<void> deleteGoal(String id) async {
    await _goals.doc(id).delete();
  }
}
