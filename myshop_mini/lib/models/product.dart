import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final String image; // asset path
  final List<Color> colors;
  final List<int> sizes;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    required this.colors,
    required this.sizes,
  });
}
