import 'dart:developer';

import 'package:flutter/material.dart';

class MyBox extends StatefulWidget {
  final int number;
  const MyBox({super.key, required this.number});

  @override
  State<MyBox> createState() => _MyBoxState();
}

class _MyBoxState extends State<MyBox>
    with AutomaticKeepAliveClientMixin<MyBox> {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    log('number=> 🟢 initState: ${widget.number}');
  }

  @override
  void deactivate() {
    super.deactivate();
    log('number=> ⚠️ deactivate: ${widget.number}');
  }

  @override
  void activate() {
    super.activate();
    log('number=> ✅ activate: ${widget.number}');
  }

  @override
  void dispose() {
    super.dispose();
    log('number=> 🗑️ dispose: ${widget.number}');
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(16),
      color: Colors.amber,
      child: Text('العنصر رقم ${widget.number}'),
    );
  }
}
