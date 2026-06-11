import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../services/cart_service.dart';
import '../../services/firestore_service.dart';
import '../order/order_succes_screen.dart';

class CartScreen extends StatelessWidget {
  CartScreen({super.key});

  final FirestoreService firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Cart")),

      body: StreamBuilder<QuerySnapshot>(
        stream: CartService.getCart(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final cartItems = snapshot.data!.docs;

          if (cartItems.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Icon(Icons.shopping_cart_outlined, size: 80),

                  SizedBox(height: 10),

                  Text("Your Cart Is Empty", style: TextStyle(fontSize: 18)),
                ],
              ),
            );
          }

          int totalPrice = 0;

          for (var item in cartItems) {
            totalPrice += (item['price'] as int) * (item['qty'] as int);
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: cartItems.length,

                  itemBuilder: (context, index) {
                    final item = cartItems[index];

                    return Card(
                      margin: const EdgeInsets.all(10),

                      child: Padding(
                        padding: const EdgeInsets.all(12),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              item['name'],

                              style: const TextStyle(
                                fontSize: 18,

                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text("Rp ${item['price']}"),

                            const SizedBox(height: 10),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,

                              children: [
                                Row(
                                  children: [
                                    IconButton(
                                      onPressed: () async {
                                        await CartService.decreaseQty(
                                          item.id,
                                          item['qty'],
                                        );
                                      },

                                      icon: const Icon(Icons.remove_circle),
                                    ),

                                    Text(
                                      item['qty'].toString(),

                                      style: const TextStyle(fontSize: 18),
                                    ),

                                    IconButton(
                                      onPressed: () async {
                                        await CartService.increaseQty(
                                          item.id,
                                          item['qty'],
                                        );
                                      },

                                      icon: const Icon(Icons.add_circle),
                                    ),
                                  ],
                                ),

                                IconButton(
                                  onPressed: () async {
                                    await CartService.removeItem(item.id);
                                  },

                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              Container(
                padding: const EdgeInsets.all(20),

                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        const Text("Total", style: TextStyle(fontSize: 20)),

                        Text(
                          "Rp $totalPrice",

                          style: const TextStyle(
                            fontSize: 20,

                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    SizedBox(
                      width: double.infinity,

                      height: 50,

                      child: ElevatedButton(
                        onPressed: () async {
                          try {
                            final user = FirebaseAuth.instance.currentUser;

                            await firestoreService.saveOrder(
                              email: user?.email ?? "guest",

                              total: totalPrice,
                            );

                            await CartService.clearCart();

                            if (!context.mounted) {
                              return;
                            }

                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (_) => const OrderSuccessScreen(),
                              ),
                            );
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Error: $e")),
                            );
                          }
                        },

                        child: const Text("Checkout"),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
