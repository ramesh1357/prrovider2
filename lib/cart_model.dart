import 'package:flutter/material.dart';
import 'item_model.dart';

class CartModel extends ChangeNotifier {
  final List<ItemModel> _items = [];

  List<ItemModel> get items => _items;

  double get totalPrice => _items.fold(0, (sum, item) => sum + item.price);

  void addToCart(ItemModel item) {
    _items.add(item);
    notifyListeners();
    print("Added to cart: ${item.name}");
  }
}
