import '../controllers/selection_controller.dart';

/// Handles drag selection logic.
class DragSelectionService {
  DragSelectionService({required this.controller});

  /// Selection controller.
  final SelectionController controller;

  int? _startIndex;
  int? _currentIndex;

  /// Returns true when drag selection is active.
  bool get isDragging => _startIndex != null;

  /// Called when the user starts dragging.
  void startSelection(int index) {
    _startIndex = index;
    _currentIndex = index;

    controller.clear();
    controller.select(index);
  }

  /// Called whenever the drag position changes.
  void updateSelection(int index) {
    if (_startIndex == null) return;

    if (_currentIndex == index) return;

    _currentIndex = index;

    final start = _startIndex!;
    final end = _currentIndex!;

    controller.clear();

    final min = start < end ? start : end;
    final max = start > end ? start : end;

    controller.selectRange(List.generate(max - min + 1, (i) => min + i));
  }

  /// Called when drag ends.
  void endSelection() {
    _startIndex = null;
    _currentIndex = null;
  }
}
