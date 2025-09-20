import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider2/cart_details_screen.dart';
import 'cart_model.dart';
import 'item_model.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<ItemModel> menuItemsList = [];

  @override
  void initState() {
    super.initState();
    prepareMenu();
  }

  void prepareMenu() {
    menuItemsList = [
      ItemModel(name: "Eggs", price: 150.00),
      ItemModel(name: "Mutton", price: 800.00),
      ItemModel(name: "Chicken", price: 200.00),
      ItemModel(name: "Fish", price: 100.00),
    ];
    print("Items loaded: ${menuItemsList.length}");
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartModel>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Cartlog"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartDetailsScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: menuItemsList.length,
        itemBuilder: (context, index) {
          final item = menuItemsList[index];
          return Card(
            child: ListTile(
              title: Text(item.name),
              subtitle: Text("₹${item.price.toStringAsFixed(2)}"),
              trailing: IconButton(
                icon: const Icon(Icons.add),
                color: Colors.green,
                onPressed: () {
                  cart.addToCart(item);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${item.name} added to cart")),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
