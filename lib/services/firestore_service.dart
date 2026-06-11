import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Future<void> saveOrder({
    required String email,
    required int total,
  }) async {
    await firestore.collection('orders').add({
      'email': email,
      'total': total,
      'createdAt': Timestamp.now(),
    });
  }
}