import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Future<void> createUser({
    required String uid,
    required String name,
    required String email,
    required String role,
  }) async {

    await firestore
        .collection('users')
        .doc(uid)
        .set({
      'name': name,
      'email': email,
      'role': role,
    });
  }

  Future<String> getUserRole(
    String uid,
  ) async {

    final doc =
        await firestore
            .collection('users')
            .doc(uid)
            .get();

    if (!doc.exists) {
      return 'user';
    }

    return doc['role'];
  }
}