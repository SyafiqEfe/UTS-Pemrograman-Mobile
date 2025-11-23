import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/size_color_selector.dart';
import '../widgets/add_to_cart_bottom_sheet.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int? selectedSize;
  Color? selectedColor;

  @override
  void initState() {
    super.initState();
    selectedSize = widget.product.sizes.first;
    selectedColor = widget.product.colors.first;
  }

  void openAddToCart() {
    showModalBottomSheet(
      context: context,
      builder: (_) => AddToCartBottomSheet(product: widget.product, size: selectedSize, color: selectedColor),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    return Scaffold(
      appBar: AppBar(title: Text(p.name)),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Hero(tag: p.id, child: Image.asset(p.image, width: 220, height: 220)),
              const SizedBox(height: 12),
              Text(p.name, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              Text('\$${p.price.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.green)),
              const SizedBox(height: 16),
              SizeColorSelector(
                sizes: p.sizes,
                colors: p.colors,
                selectedSize: selectedSize,
                selectedColor: selectedColor,
                onSizeSelected: (s) => setState(() => selectedSize = s),
                onColorSelected: (c) => setState(() => selectedColor = c),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: openAddToCart,
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Add to Cart'),
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12)),
              )
            ],
          ),
        ),
      ),
    );
  }
}
