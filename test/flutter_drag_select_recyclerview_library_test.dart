import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_drag_select_recyclerview_library/flutter_drag_select_recyclerview_library.dart';

void main() {
  group('SelectionController Tests', () {
    late SelectionController controller;

    setUp(() {
      controller = SelectionController();
    });

    test('initial state is empty', () {
      expect(controller.selectedIndexes, isEmpty);
      expect(controller.selectedCount, 0);
      expect(controller.isEmpty, true);
      expect(controller.isNotEmpty, false);
    });

    test('select single item updates state and notifies listeners', () {
      int notifyCount = 0;
      controller.addListener(() => notifyCount++);

      controller.select(2);

      expect(controller.isSelected(2), true);
      expect(controller.selectedIndexes, equals({2}));
      expect(controller.selectedCount, 1);
      expect(controller.isEmpty, false);
      expect(controller.isNotEmpty, true);
      expect(notifyCount, 1);
    });

    test('unselect single item updates state and notifies listeners', () {
      controller.select(2);
      int notifyCount = 0;
      controller.addListener(() => notifyCount++);

      controller.unselect(2);

      expect(controller.isSelected(2), false);
      expect(controller.selectedIndexes, isEmpty);
      expect(notifyCount, 1);
    });

    test('toggle changes selection state', () {
      controller.toggle(5);
      expect(controller.isSelected(5), true);

      controller.toggle(5);
      expect(controller.isSelected(5), false);
    });

    test('selectRange selects multiple items and notifies', () {
      int notifyCount = 0;
      controller.addListener(() => notifyCount++);

      controller.selectRange([1, 2, 3]);

      expect(controller.selectedIndexes, equals({1, 2, 3}));
      expect(notifyCount, 1);
    });

    test('unselectRange unselects multiple items and notifies', () {
      controller.selectRange([1, 2, 3, 4]);
      int notifyCount = 0;
      controller.addListener(() => notifyCount++);

      controller.unselectRange([2, 3]);

      expect(controller.selectedIndexes, equals({1, 4}));
      expect(notifyCount, 1);
    });

    test('selectAll selects all items up to count', () {
      controller.selectAll(5);
      expect(controller.selectedIndexes, equals({0, 1, 2, 3, 4}));
    });

    test('clear resets selections', () {
      controller.selectRange([1, 3, 5]);
      controller.clear();
      expect(controller.selectedIndexes, isEmpty);
    });
  });
}
