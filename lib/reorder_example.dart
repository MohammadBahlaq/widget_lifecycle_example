import 'package:flutter/material.dart';
import 'package:widget_lifcycle_example/my_box.dart';

class ReorderExample extends StatefulWidget {
  const ReorderExample({super.key});

  @override
  State<ReorderExample> createState() => _ReorderExampleState();
}

class _ReorderExampleState extends State<ReorderExample> {
  List<int> numbers = [1, 2, 3];

  void swap() {
    setState(() {
      numbers = numbers.reversed.toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("تبديل العناصر")),
      body: Column(
        children: [
          ElevatedButton(onPressed: swap, child: const Text("اعكس الترتيب")),
          Expanded(
            child: ReorderableListView(
              onReorder: (oldIndex, newIndex) {},
              children: numbers
                  .map((number) => MyBox(key: ValueKey(number), number: number))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
