import 'dart:math';

import 'package:flutter/material.dart';

class GridLayoutHelper {
  GridLayoutHelper({
    required this.crossAxisCount,
    required this.spacing,
    required this.padding,
    this.childAspectRatio = 1.0,
  });

  final int crossAxisCount;
  final double spacing;
  final EdgeInsets padding;
  final double childAspectRatio;

  /// Returns the item index from the finger position.
  int? getIndexFromPosition({
    required Offset position,
    required Size gridSize,
    required int itemCount,
  }) {
    final usableWidth = gridSize.width - padding.left - padding.right;

    final itemWidth =
        (usableWidth - (crossAxisCount - 1) * spacing) / crossAxisCount;

    final itemHeight = itemWidth / childAspectRatio;

    final dx = position.dx - padding.left;
    final dy = position.dy - padding.top;

    if (dx < 0 || dy < 0) return null;

    final column = dx ~/ (itemWidth + spacing);

    final row = dy ~/ (itemHeight + spacing);

    if (column >= crossAxisCount) return null;

    final index = row * crossAxisCount + column;

    if (index >= itemCount) return null;

    return max(0, index);
  }
}
