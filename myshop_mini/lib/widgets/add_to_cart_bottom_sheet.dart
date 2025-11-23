import 'package:flutter/material.dart';
import '../models/product.dart';

class AddToCartBottomSheet extends StatelessWidget {
  final Product product;
  final int? size;
  final Color? color;
  const AddToCartBottomSheet({super.key, required this.product, this.size, this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(product.image, width: 80, height: 80),
              const SizedBox(width: 12),
              Expanded(child: Text(product.name, style: Theme.of(context).textTheme.titleMedium)),
              Text('\$${product.price.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.green)),
            ],
          ),
          const SizedBox(height: 12),
          Text('Size: ${size ?? '-'}'),
          const SizedBox(height: 6),
          Row(children: [const Text('Color: '), Container(width: 18, height: 18, decoration: BoxDecoration(color: color ?? Colors.transparent, shape: BoxShape.circle, border: Border.all(color: Colors.black12))) ]),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to cart')));
                  },
                  child: const Text('Confirm Add to Cart'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
