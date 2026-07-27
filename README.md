# flutter_drag_select_recyclerview_library

[![Flutter Version](https://img.shields.io/badge/Flutter-%3E%3D1.17.0-blue.svg)](https://flutter.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-orange.svg)](#)

**flutter_drag_select_recyclerview_library** is a premium, highly customizable, and interactive real-time drag-to-select list and grid library for Flutter. It features smooth long-press gesture detection, coordinate-based grid/list cell boundary tracking, automated edge-scrolling triggers, custom item selectors, and a flexible programmatic selection controller.

---

## 📷 Preview

<p align="center">
  <img src="assets/drag_select_recyclerview.gif" alt="Drag Select RecyclerView Preview" width="320"/>
</p>

*A premium drag-to-select presentation showcasing smooth item selection, active boundary highlights, and dynamic selection counting.*

---

## ✨ Features

- **📊 Smooth Gesture-Based Selection**
  - Long-press to initiate selection mode and slide over items to select/deselect multiple rows or cells seamlessly.
  - Normal tap to select or toggle individual items.
- **⚡ Smart Auto-Scrolling**
  - Automatically scrolls the viewport up or down when dragging close to the top or bottom edges of the screen, ensuring you can select items beyond the visible view area.
- **📐 Flexible Layout Support**
  - Native support for both Grid (`DragLayout.grid`) and List (`DragLayout.list`) view formats.
  - Fully adjustable columns count (`crossAxisCount`), main-axis and cross-axis spacing.
- **🎨 Custom Selection Aesthetics**
  - Modify highlighting overlay color, selected border colors, and border widths to match your app's visual style.
- **🕹️ Powerful Programmatic Control**
  - Query selected indices, select/unselect ranges, check empty status, toggle selections, and select all or clear selections easily via `SelectionController`.

---

## 📦 Installation

To use this library in your Flutter project, add it to your `pubspec.yaml` dependencies:

```yaml
dependencies:
  flutter:
    sdk: flutter
  # From pub.dev (once published)
  flutter_drag_select_recyclerview_library: ^0.0.1
```

Or reference it directly from a Git repository:

```yaml
dependencies:
  flutter_drag_select_recyclerview_library:
    git:
      url: https://github.com/Harshc216/flutter_drag_select_recyclerview.git
      ref: main
```

---

## 🚀 Usage

Import the package in your Dart code:

```dart
import 'package:flutter_drag_select_recyclerview_library/flutter_drag_select_recyclerview_library.dart';
```

### 1. Initialize the Selection Controller

```dart
final SelectionController _controller = SelectionController();

@override
void initState() {
  super.initState();
  _controller.addListener(() {
    // Rebuild or handle selection changes
    setState(() {});
  });
}

@override
void dispose() {
  _controller.dispose();
  super.dispose();
}
```

### 2. Implement the Drag Select View

#### A. Standard Grid View Layout
```dart
DragSelectView(
  itemCount: 60,
  controller: _controller,
  layout: DragLayout.grid,
  crossAxisCount: 3,
  mainAxisSpacing: 8,
  crossAxisSpacing: 8,
  itemBuilder: (context, index, isSelected) {
    return Card(
      color: isSelected ? Colors.blue.shade100 : Colors.grey.shade100,
      child: Center(
        child: Text('Item $index'),
      ),
    );
  },
)
```

#### B. List View Layout
```dart
DragSelectView(
  itemCount: 60,
  controller: _controller,
  layout: DragLayout.list,
  itemHeight: 70, // Required height for list view items
  itemBuilder: (context, index, isSelected) {
    return ListTile(
      title: Text('List Item $index'),
      leading: CircleAvatar(
        backgroundColor: isSelected ? Colors.blue : Colors.grey.shade300,
        child: Text('$index'),
      ),
    );
  },
)
```

---

## 🛠️ API Reference

### `DragSelectView` properties:

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `itemCount` | `int` | *Required* | Total number of items in the list/grid. |
| `controller` | `SelectionController` | *Required* | The selection controller that maintains selection state. |
| `itemBuilder` | `DragSelectItemBuilder` | *Required* | Builder callback that defines the visual child item given its index and selection state. |
| `layout` | `DragLayout` | `DragLayout.grid` | Which layout to display (`DragLayout.grid` or `DragLayout.list`). |
| `crossAxisCount` | `int` | `3` | Number of columns in Grid view layout. |
| `mainAxisSpacing` | `double` | `8.0` | Vertical spacing between items. |
| `crossAxisSpacing` | `double` | `8.0` | Horizontal spacing between grid items. |
| `padding` | `EdgeInsets` | `EdgeInsets.all(8)` | Viewport padding constraint. |
| `scrollController` | `ScrollController?` | `null` | Custom scroll controller instance. |
| `physics` | `ScrollPhysics?` | `null` | Scroll physics settings. |
| `selectedColor` | `Color` | `Color(0x553498DB)` | Background color overlay for selected items. |
| `selectedBorderColor` | `Color` | `Colors.blue` | Border color for selected items. |
| `selectedBorderWidth` | `double` | `2.0` | Border thickness for selected items. |
| `childAspectRatio` | `double` | `1.0` | Aspect ratio for items in Grid layout. |
| `itemHeight` | `double` | `72.0` | Explicit item height for List layout. |

### `SelectionController` APIs:

| Method / Getter | Type | Description |
| :--- | :--- | :--- |
| `selectedIndexes` | `Set<int>` | Returns an unmodifiable set of all selected item indexes. |
| `selectedCount` | `int` | Total number of selected items. |
| `isEmpty` | `bool` | Returns `true` if no items are currently selected. |
| `isNotEmpty` | `bool` | Returns `true` if at least one item is selected. |
| `isSelected(int index)` | `bool` | Check if a specific index is selected. |
| `select(int index)` | `void` | Select a single item index. |
| `unselect(int index)` | `void` | Deselect a single item index. |
| `toggle(int index)` | `void` | Toggles the selection state of the given index. |
| `selectRange(Iterable<int> indexes)` | `void` | Select a range of indexes at once. |
| `unselectRange(Iterable<int> indexes)` | `void` | Deselect a range of indexes at once. |
| `selectAll(int itemCount)` | `void` | Selects all items from `0` up to `itemCount - 1`. |
| `clear()` | `void` | Clears all selections. |

---

## 📄 License

```lic
MIT License

Copyright (c) 2026 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
