import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/food_model.dart';

class CartService {

  static final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  static final FirebaseAuth auth =
      FirebaseAuth.instance;

  static Future<void> addToCart(
      Food food) async {

    final uid =
        auth.currentUser!.uid;

    final query =
        await firestore
            .collection('cart')
            .where(
              'uid',
              isEqualTo: uid,
            )
            .where(
              'name',
              isEqualTo: food.name,
            )
            .get();

    if (query.docs.isNotEmpty) {

      final doc =
          query.docs.first;

      await doc.reference.update({

        'qty':
            doc['qty'] + 1,
      });

    } else {

      await firestore
          .collection('cart')
          .add({

        'uid': uid,
        'name': food.name,
        'category':
            food.category,
        'price': food.price,
        'description':
            food.description,
        'qty': 1,
      });
    }
  }

  static Stream<QuerySnapshot>
      getCart() {

    final uid =
        auth.currentUser!.uid;

    return firestore
        .collection('cart')
        .where(
          'uid',
          isEqualTo: uid,
        )
        .snapshots();
  }

  static Future<void> removeItem(
      String docId) async {

    await firestore
        .collection('cart')
        .doc(docId)
        .delete();
  }

  static Future<void> increaseQty(
      String docId,
      int qty) async {

    await firestore
        .collection('cart')
        .doc(docId)
        .update({

      'qty': qty + 1,
    });
  }

  static Future<void> decreaseQty(
      String docId,
      int qty) async {

    if (qty <= 1) {

      await removeItem(docId);

    } else {

      await firestore
          .collection('cart')
          .doc(docId)
          .update({

        'qty': qty - 1,
      });
    }
  }

  static Future<void> clearCart()
      async {

    final uid =
        auth.currentUser!.uid;

    final docs =
        await firestore
            .collection('cart')
            .where(
              'uid',
              isEqualTo: uid,
            )
            .get();

    for (var doc
        in docs.docs) {

      await doc.reference.delete();
    }
  }
}