import 'food_model.dart';

class CartItem {
  Food food;
  int qty;

  CartItem({
    required this.food,
    this.qty = 1,
  });
}