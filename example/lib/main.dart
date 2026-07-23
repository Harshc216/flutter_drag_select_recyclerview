import 'package:flutter/material.dart';
import 'package:flutter_drag_select_recyclerview_library/flutter_drag_select_recyclerview_library.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Drag Select Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const DragSelectDemoPage(),
    );
  }
}

class DragSelectDemoPage extends StatefulWidget {
  const DragSelectDemoPage({super.key});

  @override
  State<DragSelectDemoPage> createState() => _DragSelectDemoPageState();
}

class _DragSelectDemoPageState extends State<DragSelectDemoPage> {
  final SelectionController _controller = SelectionController();
  DragLayout _layout = DragLayout.grid;
  final int _itemCount = 60;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onSelectionChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onSelectionChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onSelectionChanged() {
    // Rebuild page header to update selected count
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Drag Select Demo'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          IconButton(
            icon: Icon(_layout == DragLayout.grid ? Icons.list : Icons.grid_on),
            tooltip: _layout == DragLayout.grid ? 'Switch to List' : 'Switch to Grid',
            onPressed: () {
              setState(() {
                _layout = _layout == DragLayout.grid ? DragLayout.list : DragLayout.grid;
              });
            },
          ),
          if (_controller.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear_all),
              tooltip: 'Clear Selection',
              onPressed: () => _controller.clear(),
            ),
        ],
      ),
      body: Column(
        children: [
          // Selection status banner
          Container(
            color: Theme.of(context).colorScheme.secondaryContainer,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _controller.isEmpty
                      ? 'Long-press and drag to select items'
                      : '${_controller.selectedCount} items selected',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                if (_controller.isNotEmpty)
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Selected indexes: ${_controller.selectedIndexes.join(", ")}'),
                        ),
                      );
                    },
                    child: const Text('Action'),
                  ),
              ],
            ),
          ),
          Expanded(
            child: DragSelectView(
              itemCount: _itemCount,
              controller: _controller,
              layout: _layout,
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              padding: const EdgeInsets.all(12),
              itemHeight: 70, // for list view items
              itemBuilder: (context, index, isSelected) {
                if (_layout == DragLayout.grid) {
                  return Card(
                    margin: EdgeInsets.zero,
                    color: isSelected
                        ? Colors.blue.shade100
                        : Colors.grey.shade100,
                    child: Center(
                      child: Text(
                        'Item $index',
                        style: TextStyle(
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                } else {
                  return ListTile(
                    title: Text('List Item $index'),
                    subtitle: const Text('Drag selection item'),
                    leading: CircleAvatar(
                      backgroundColor: isSelected ? Colors.blue : Colors.grey.shade300,
                      child: Text(
                        '$index',
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
