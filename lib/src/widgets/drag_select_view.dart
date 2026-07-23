import 'package:flutter/material.dart';

import '../controllers/selection_controller.dart';
import '../enums/drag_layout.dart';
import '../helpers/auto_scroll_helper.dart';
import '../helpers/grid_layout_helper.dart';
import '../services/drag_selection_service.dart';
import 'drag_select_item.dart';

/// Builds each selectable item.
typedef DragSelectItemBuilder = Widget Function(
  BuildContext context,
  int index,
  bool isSelected,
);

/// A reusable widget that supports drag selection
/// for GridView and ListView.
class DragSelectView extends StatefulWidget {
  const DragSelectView({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    required this.controller,
    this.layout = DragLayout.grid,
    this.crossAxisCount = 3,
    this.mainAxisSpacing = 8,
    this.crossAxisSpacing = 8,
    this.padding = const EdgeInsets.all(8),
    this.scrollController,
    this.physics,
    this.selectedColor = const Color(0x553498DB),
    this.selectedBorderColor = Colors.blue,
    this.selectedBorderWidth = 2,
    this.childAspectRatio = 1.0,
    this.itemHeight = 72.0,
  });

  /// Total items.
  final int itemCount;

  /// Selection controller.
  final SelectionController controller;

  /// Grid or List.
  final DragLayout layout;

  /// Item builder.
  final DragSelectItemBuilder itemBuilder;

  /// Grid columns.
  final int crossAxisCount;

  /// Vertical spacing.
  final double mainAxisSpacing;

  /// Horizontal spacing.
  final double crossAxisSpacing;

  /// Padding.
  final EdgeInsets padding;

  /// Scroll controller.
  final ScrollController? scrollController;

  /// Scroll physics.
  final ScrollPhysics? physics;

  /// Selected background.
  final Color selectedColor;

  /// Selected border color.
  final Color selectedBorderColor;

  /// Selected border width.
  final double selectedBorderWidth;

  /// Aspect ratio for grid view items.
  final double childAspectRatio;

  /// Height for list view items.
  final double itemHeight;

  @override
  State<DragSelectView> createState() => _DragSelectViewState();
}

class _DragSelectViewState extends State<DragSelectView> {
  late final DragSelectionService _service;
  late final ScrollController _scrollController;
  late final AutoScrollHelper _autoScrollHelper;
  final GlobalKey _viewportKey = GlobalKey();

  bool _ownScrollController = false;
  bool _isDragging = false;
  int? _currentIndex;

  @override
  void initState() {
    super.initState();

    _service = DragSelectionService(
      controller: widget.controller,
    );

    if (widget.scrollController == null) {
      _ownScrollController = true;
      _scrollController = ScrollController();
    } else {
      _scrollController = widget.scrollController!;
    }

    _autoScrollHelper = AutoScrollHelper(
      scrollController: _scrollController,
    );
  }

  @override
  void dispose() {
    _autoScrollHelper.stop();
    if (_ownScrollController) {
      _scrollController.dispose();
    }
    super.dispose();
  }

  void _startDrag(int index) {
    _isDragging = true;
    _currentIndex = index;

    _service.startSelection(index);
  }

  void _updateDrag(Offset globalPosition) {
    if (!_isDragging) return;

    final RenderBox? renderBox = _viewportKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final localPosition = renderBox.globalToLocal(globalPosition);
    final viewportHeight = renderBox.size.height;

    _autoScrollHelper.checkAndScroll(
      localY: localPosition.dy,
      viewportHeight: viewportHeight,
      onScrollUpdate: () {
        _updateSelectionForPosition(globalPosition);
      },
    );

    _updateSelectionForPosition(globalPosition);
  }

  void _updateSelectionForPosition(Offset globalPosition) {
    final RenderBox? renderBox = _viewportKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final localPosition = renderBox.globalToLocal(globalPosition);
    final int? index = _getIndexFromLocalPosition(localPosition);

    if (index != null && index != _currentIndex) {
      _currentIndex = index;
      _service.updateSelection(index);
    }
  }

  int? _getIndexFromLocalPosition(Offset localPosition) {
    final RenderBox? renderBox = _viewportKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return null;

    final gridSize = renderBox.size;
    final scrollOffset = _scrollController.offset;

    if (widget.layout == DragLayout.grid) {
      final helper = GridLayoutHelper(
        crossAxisCount: widget.crossAxisCount,
        spacing: widget.crossAxisSpacing,
        padding: widget.padding,
        childAspectRatio: widget.childAspectRatio,
      );

      final adjustedPosition = Offset(
        localPosition.dx,
        localPosition.dy + scrollOffset,
      );

      return helper.getIndexFromPosition(
        position: adjustedPosition,
        gridSize: gridSize,
        itemCount: widget.itemCount,
      );
    } else {
      // List layout calculation
      final usableWidth = gridSize.width - widget.padding.left - widget.padding.right;
      final dy = localPosition.dy + scrollOffset - widget.padding.top;
      final dx = localPosition.dx - widget.padding.left;

      if (dx < 0 || dx > usableWidth || dy < 0) return null;

      final index = dy ~/ (widget.itemHeight + widget.mainAxisSpacing);
      if (index >= widget.itemCount) return null;

      return index;
    }
  }

  void _endDrag() {
    _isDragging = false;
    _currentIndex = null;
    _autoScrollHelper.stop();
    _service.endSelection();
  }

  Widget _buildItem(BuildContext context, int index) {
    final isSelected = widget.controller.isSelected(index);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onLongPressStart: (details) {
        _startDrag(index);
      },
      onLongPressMoveUpdate: (details) {
        _updateDrag(details.globalPosition);
      },
      onLongPressEnd: (_) {
        _endDrag();
      },
      onTap: () {
        widget.controller.toggle(index);
      },
      child: DragSelectItem(
        isSelected: isSelected,
        selectedColor: widget.selectedColor,
        borderColor: widget.selectedBorderColor,
        borderWidth: widget.selectedBorderWidth,
        child: widget.itemBuilder(context, index, isSelected),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        if (widget.layout == DragLayout.grid) {
          return GridView.builder(
            key: _viewportKey,
            controller: _scrollController,
            physics: widget.physics,
            padding: widget.padding,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: widget.crossAxisCount,
              mainAxisSpacing: widget.mainAxisSpacing,
              crossAxisSpacing: widget.crossAxisSpacing,
              childAspectRatio: widget.childAspectRatio,
            ),
            itemCount: widget.itemCount,
            itemBuilder: (context, index) => _buildItem(context, index),
          );
        } else {
          return ListView.builder(
            key: _viewportKey,
            controller: _scrollController,
            physics: widget.physics,
            padding: widget.padding,
            itemCount: widget.itemCount,
            itemBuilder: (context, index) => SizedBox(
              height: widget.itemHeight + widget.mainAxisSpacing,
              child: Padding(
                padding: EdgeInsets.only(bottom: widget.mainAxisSpacing),
                child: _buildItem(context, index),
              ),
            ),
          );
        }
      },
    );
  }
}