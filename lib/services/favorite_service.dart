import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/food_model.dart';

class FavoriteService {

  static final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  static final FirebaseAuth auth =
      FirebaseAuth.instance;

  static Future<void> toggleFavorite(
      Food food) async {

    final uid =
        auth.currentUser!.uid;

    final query =
        await firestore
            .collection('favorites')
            .where('uid',
                isEqualTo: uid)
            .where('name',
                isEqualTo: food.name)
            .get();

    if (query.docs.isNotEmpty) {

      await query.docs.first.reference
          .delete();

    } else {

      await firestore
          .collection('favorites')
          .add({

        'uid': uid,
        'name': food.name,
        'category':
            food.category,
        'price': food.price,
        'description':
            food.description,
      });
    }
  }

  static Stream<QuerySnapshot>
      getFavorites() {

    final uid =
        auth.currentUser!.uid;

    return firestore
        .collection('favorites')
        .where(
          'uid',
          isEqualTo: uid,
        )
        .snapshots();
  }

  static Future<bool> isFavorite(
      Food food) async {

    final uid =
        auth.currentUser!.uid;

    final query =
        await firestore
            .collection('favorites')
            .where('uid',
                isEqualTo: uid)
            .where('name',
                isEqualTo: food.name)
            .get();

    return query.docs.isNotEmpty;
  }
}