import 'package:flutter/material.dart';

class DragSelectItem extends StatelessWidget {
  const DragSelectItem({
    super.key,
    required this.child,
    required this.isSelected,
    this.selectedColor = const Color(0x553498DB),
    this.borderColor = Colors.blue,
    this.borderWidth = 2,
  });

  /// Original child widget.
  final Widget child;

  /// Whether this item is selected.
  final bool isSelected;

  /// Selection overlay color.
  final Color selectedColor;

  /// Border color.
  final Color borderColor;

  /// Border width.
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),

      decoration: BoxDecoration(
        color: isSelected ? selectedColor : Colors.transparent,

        border: Border.all(
          color: isSelected
              ? borderColor
              : Colors.transparent,
          width: borderWidth,
        ),

        borderRadius: BorderRadius.circular(8),
      ),

      child: child,
    );
  }
}