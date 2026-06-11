import 'package:cloud_firestore/cloud_firestore.dart';

class FoodService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Stream<QuerySnapshot> getFoods() {
    return firestore.collection('foods').snapshots();
  }

  Future<void> addFood({
    required String name,
    required String category,
    required int price,
    required String description,
    required String image, // ← tambahkan ini
  }) async {
    await firestore.collection('foods').add({
      'name': name,
      'category': category,
      'price': price,
      'description': description,
      'image': image, // ← tambahkan ini
    });
  }

  Future<void> deleteFood(String id) async {
    await firestore.collection('foods').doc(id).delete();
  }

  Future<void> updateFood({
    required String id,
    required String name,
    required String category,
    required int price,
    required String description,
  }) async {
    await firestore.collection('foods').doc(id).update({
      'name': name,
      'category': category,
      'price': price,
      'description': description,
    });
  }
}
