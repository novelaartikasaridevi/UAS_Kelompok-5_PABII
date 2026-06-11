import 'dart:convert';

import 'package:flutter/material.dart';

import '../models/food_model.dart';
import '../screens/detail/food_detail_screen.dart';
import '../services/favorite_service.dart';

class FoodCard extends StatefulWidget {
  final Food food;

  const FoodCard({
    super.key,
    required this.food,
  });

  @override
  State<FoodCard> createState() =>
      _FoodCardState();
}

class _FoodCardState
    extends State<FoodCard> {

  @override
  Widget build(BuildContext context) {

    return FutureBuilder<bool>(
      future:
          FavoriteService.isFavorite(
        widget.food,
      ),

      builder: (
        context,
        snapshot,
      ) {

        final isFavorite =
            snapshot.data ?? false;

        return InkWell(
          onTap: () {

            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) =>
                    FoodDetailScreen(
                  food: widget.food,
                ),
              ),
            );
          },

          child: Card(
            elevation: 3,

            margin:
                const EdgeInsets.only(
              bottom: 16,
            ),

            child: Padding(
              padding:
                  const EdgeInsets.all(
                12,
              ),

              child: Row(
                children: [

                  Container(
                    width: 80,
                    height: 80,

                    decoration:
                        BoxDecoration(
                      color: Colors
                          .orange
                          .shade100,

                      borderRadius:
                          BorderRadius
                              .circular(
                        12,
                      ),
                    ),

                    child: widget.food.image.isNotEmpty
                        ? Image.memory(
                            base64Decode(widget.food.image),
                            fit: BoxFit.cover,
                          )
                        : const Icon(
                            Icons.fastfood,
                            size: 40,
                          ),
                  ),

                  const SizedBox(
                    width: 12,
                  ),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        Text(
                          widget
                              .food.name,

                          style:
                              const TextStyle(
                            fontSize:
                                18,

                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        const SizedBox(
                          height: 5,
                        ),

                        Text(
                          widget.food
                              .category,
                        ),

                        const SizedBox(
                          height: 5,
                        ),

                        Text(
                          "Rp ${widget.food.price}",
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    icon: Icon(
                      isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,

                      color:
                          isFavorite
                              ? Colors.red
                              : null,
                    ),

                    onPressed:
                        () async {

                      await FavoriteService
                          .toggleFavorite(
                        widget.food,
                      );

                      setState(() {});
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}