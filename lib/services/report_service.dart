import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ReportService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current logged-in user
  User get _currentUser {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Please log in before submitting a report.');
    }

    return user;
  }

  // Get reports submitted by the current resident
  Stream<QuerySnapshot<Map<String, dynamic>>> residentReports() {
    final uid = _currentUser.uid;

    return _db
        .collection('reports')
        .where('residentId', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // Get all submitted reports (Admin)
  Stream<QuerySnapshot<Map<String, dynamic>>> allReports() {
    return _db
        .collection('reports')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> submitReport({
    required String title,
    required String description,
    required String category,
    required String location,
    required double? latitude,
    required double? longitude,
  }) async {
    final user = _currentUser;

    await _db.collection('reports').add({
      'residentId': user.uid,
      'residentEmail': user.email,
      'title': title.trim(),
      'description': description.trim(),
      'category': category,
      'location': location.trim(),
      'latitude': latitude,
      'longitude': longitude,
      'status': 'Pending',
      'adminReply': '',
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // Update report status and reply (Admin)
  Future<void> updateStatus(
    String reportId,
    String status,
    String reply,
  ) async {
    final user = _currentUser;

    final userDocument = await _db.collection('users').doc(user.uid).get();

    final role = userDocument.data()?['role'];

    if (role != 'admin') {
      throw Exception('Only an admin account can update report status.');
    }

    await _db.collection('reports').doc(reportId).update({
      'status': status,
      'adminReply': reply.trim(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}
