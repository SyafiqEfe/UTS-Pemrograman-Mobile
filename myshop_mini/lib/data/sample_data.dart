import 'package:flutter/material.dart';
import '../models/product.dart';

final categories = <Map<String, dynamic>>[
  {'name': 'Sneakers', 'icon': Icons.directions_run},
  {'name': 'Casual', 'icon': Icons.style},
  {'name': 'Boots', 'icon': Icons.account_tree},
];

final products = <Product>[
  Product(
    id: 's1',
    name: 'Air Modern 1',
    category: 'Sneakers',
    price: 129.99,
    image: 'assets/images/shoes/shoe1.png',
    colors: [Colors.black, Colors.white, Colors.redAccent],
    sizes: [38, 39, 40, 41, 42],
  ),
  Product(
    id: 's2',
    name: 'Cloud Runner',
    category: 'Sneakers',
    price: 149.99,
    image: 'assets/images/shoes/shoe2.png',
    colors: [Colors.blueGrey, Colors.yellow, Colors.black],
    sizes: [39, 40, 41, 42, 43],
  ),
  Product(
    id: 'c1',
    name: 'Everyday Loafer',
    category: 'Casual',
    price: 89.99,
    image: 'assets/images/shoes/shoe3.png',
    colors: [Colors.brown, Colors.black],
    sizes: [37, 38, 39, 40, 41],
  ),
  Product(
    id: 'c2',
    name: 'Minimal SlipOn',
    category: 'Casual',
    price: 79.99,
    image: 'assets/images/shoes/shoe4.png',
    colors: [Colors.white, Colors.blue],
    sizes: [36, 37, 38, 39, 40],
  ),
  Product(
    id: 'b1',
    name: 'Desert Boots',
    category: 'Boots',
    price: 139.99,
    image: 'assets/images/shoes/shoe5.png',
    colors: [Colors.brown, Colors.black],
    sizes: [40, 41, 42, 43],
  ),
  Product(
    id: 'b2',
    name: 'Urban Hiker',
    category: 'Boots',
    price: 159.99,
    image: 'assets/images/shoes/shoe6.png',
    colors: [Colors.green, Colors.grey],
    sizes: [41, 42, 43, 44],
  ),
];
