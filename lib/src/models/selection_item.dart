/// Represents a single item in the drag selection list/grid.
///
/// [T] is the type of data associated with the item.
class SelectionItem<T> {
  /// Creates a selection item.
  SelectionItem({
    required this.index,
    required this.data,
    this.isSelected = false,
  });

  /// Position of the item in the list.
  final int index;

  /// Actual data associated with the item.
  final T data;

  /// Whether this item is currently selected.
  bool isSelected;

  /// Creates a copy with updated values.
  SelectionItem<T> copyWith({int? index, T? data, bool? isSelected}) {
    return SelectionItem<T>(
      index: index ?? this.index,
      data: data ?? this.data,
      isSelected: isSelected ?? this.isSelected,
    );
  }

  @override
  String toString() {
    return 'SelectionItem(index: $index, isSelected: $isSelected, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return other is SelectionItem<T> &&
        other.index == index &&
        other.data == data &&
        other.isSelected == isSelected;
  }

  @override
  int get hashCode => Object.hash(index, data, isSelected);
}
