import 'package:flutter/material.dart';

class SizeColorSelector extends StatelessWidget {
  final List<int> sizes;
  final List<Color> colors;
  final int? selectedSize;
  final Color? selectedColor;
  final ValueChanged<int> onSizeSelected;
  final ValueChanged<Color> onColorSelected;

  const SizeColorSelector({
    super.key,
    required this.sizes,
    required this.colors,
    required this.selectedSize,
    required this.selectedColor,
    required this.onSizeSelected,
    required this.onColorSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Wrap(
          spacing: 8,
          children: sizes.map((s) {
            final isSelected = s == selectedSize;
            return GestureDetector(
              onTap: () => onSizeSelected(s),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? Theme.of(context).primaryColor : Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('$s', style: TextStyle(color: isSelected ? Colors.white : null)),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: colors.map((c) {
            final isSelected = c == selectedColor;
            return GestureDetector(
              onTap: () => onColorSelected(c),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 6),
                width: isSelected ? 36 : 28,
                height: isSelected ? 36 : 28,
                decoration: BoxDecoration(
                  color: c,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black12),
                ),
              ),
            );
          }).toList(),
        )
      ],
    );
  }
}
