import 'package:flutter/material.dart';
import 'package:widget_lifcycle_example/my_box.dart';

class KeepAliveExample extends StatelessWidget {
  const KeepAliveExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Keep Alive Example')),
      body: ListView.builder(
        addAutomaticKeepAlives: true,
        itemBuilder: (_, index) => MyBox(number: index),
        itemCount: 100,
      ),
    );
  }
}
