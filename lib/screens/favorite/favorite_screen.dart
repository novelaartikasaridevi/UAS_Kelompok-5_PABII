import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/food_model.dart';
import '../../services/favorite_service.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorite Foods")),

      body: StreamBuilder<QuerySnapshot>(
        stream: FavoriteService.getFavorites(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final favorites = snapshot.data!.docs;

          if (favorites.isEmpty) {
            return const Center(child: Text("No Favorite Foods Yet ❤️"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),

            itemCount: favorites.length,

            itemBuilder: (context, index) {
              final food = favorites[index];

              return Card(
                elevation: 3,

                margin: const EdgeInsets.only(bottom: 12),

                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.fastfood)),

                  title: Text(food['name']),

                  subtitle: Text("Rp ${food['price']}"),

                  trailing: IconButton(
                    icon: const Icon(Icons.favorite, color: Colors.red),

                    onPressed: () async {
                      await FavoriteService.toggleFavorite(
                        Food(
                          name: food['name'],

                          category: food['category'],

                          price: food['price'],

                          image: food['image'] ?? '',

                          description: food['description'],  
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
