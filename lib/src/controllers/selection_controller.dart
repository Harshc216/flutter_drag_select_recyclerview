import 'package:flutter/foundation.dart';

/// Controls the selection state of items.
class SelectionController extends ChangeNotifier {
  /// Stores selected item indexes.
  final Set<int> _selectedIndexes = <int>{};

  /// Returns all selected indexes.
  Set<int> get selectedIndexes => Set.unmodifiable(_selectedIndexes);

  /// Returns total selected items.
  int get selectedCount => _selectedIndexes.length;

  /// Returns true if no item is selected.
  bool get isEmpty => _selectedIndexes.isEmpty;

  /// Returns true if at least one item is selected.
  bool get isNotEmpty => _selectedIndexes.isNotEmpty;

  /// Checks whether an index is selected.
  bool isSelected(int index) {
    return _selectedIndexes.contains(index);
  }

  /// Select a single item.
  void select(int index) {
    if (_selectedIndexes.add(index)) {
      notifyListeners();
    }
  }

  /// Unselect a single item.
  void unselect(int index) {
    if (_selectedIndexes.remove(index)) {
      notifyListeners();
    }
  }

  /// Toggle selection.
  void toggle(int index) {
    if (_selectedIndexes.contains(index)) {
      _selectedIndexes.remove(index);
    } else {
      _selectedIndexes.add(index);
    }
    notifyListeners();
  }

  /// Select multiple items.
  void selectRange(Iterable<int> indexes) {
    bool changed = false;

    for (final index in indexes) {
      changed |= _selectedIndexes.add(index);
    }

    if (changed) {
      notifyListeners();
    }
  }

  /// Unselect multiple items.
  void unselectRange(Iterable<int> indexes) {
    bool changed = false;

    for (final index in indexes) {
      changed |= _selectedIndexes.remove(index);
    }

    if (changed) {
      notifyListeners();
    }
  }

  /// Select all items.
  void selectAll(int itemCount) {
    _selectedIndexes
      ..clear()
      ..addAll(List.generate(itemCount, (i) => i));

    notifyListeners();
  }

  /// Clears all selections.
  void clear() {
    if (_selectedIndexes.isNotEmpty) {
      _selectedIndexes.clear();
      notifyListeners();
    }
  }
}
