import 'package:flutter/material.dart';

import '../controllers/selection_controller.dart';
import '../enums/drag_layout.dart';
import 'drag_select_view.dart';

/// A convenience grid-view implementation that supports drag selection.
class DragSelectGridView extends StatelessWidget {
  const DragSelectGridView({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    required this.controller,
    this.crossAxisCount = 3,
    this.spacing = 8,
    this.padding = const EdgeInsets.all(8),
  });

  /// Total number of items.
  final int itemCount;

  /// Selection controller.
  final SelectionController controller;

  /// Builds each item.
  final DragSelectItemBuilder itemBuilder;

  /// Number of columns.
  final int crossAxisCount;

  /// Grid spacing.
  final double spacing;

  /// Grid padding.
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return DragSelectView(
      itemCount: itemCount,
      itemBuilder: itemBuilder,
      controller: controller,
      layout: DragLayout.grid,
      crossAxisCount: crossAxisCount,
      mainAxisSpacing: spacing,
      crossAxisSpacing: spacing,
      padding: padding,
    );
  }
}
