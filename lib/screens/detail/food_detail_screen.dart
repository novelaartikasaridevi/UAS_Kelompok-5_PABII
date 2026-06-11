import 'dart:convert';
import 'package:flutter/material.dart';
import '../../services/cart_service.dart';
import '../../models/food_model.dart';
import '../home/fullscreen_image_screen.dart';

class FoodDetailScreen extends StatelessWidget {
  final Food food;

  const FoodDetailScreen({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(food.name)),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            GestureDetector(
              onTap: food.image.isNotEmpty
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FullScreenImageScreen(
                            imageBase64: food.image,
                          ),
                        ),
                      );
                    }
                  : null,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: food.image.isNotEmpty
                    ? Image.memory(
                        base64Decode(food.image),
                        width: double.infinity,
                        height: 220,
                        fit: BoxFit.cover,
                      )
                    : Container(
                        width: double.infinity,
                        height: 220,
                        color: Colors.orange.shade100,
                        child: const Center(
                          child: Icon(
                            Icons.fastfood,
                            size: 100,
                          ),
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              food.name,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              "Rp ${food.price}",
              style: const TextStyle(
                fontSize: 20,
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Description",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(food.description),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: () async {
                  await CartService.addToCart(food);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${food.name} added to cart")),
                  );
                },
                child: const Text("Add To Cart"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
