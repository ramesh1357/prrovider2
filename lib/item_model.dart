import 'package:flutter/material.dart';

class ItemModel extends ChangeNotifier{
  String name;
  double price;
  ItemModel({required this.name,required this.price});
}