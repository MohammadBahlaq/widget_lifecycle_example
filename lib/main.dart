import 'package:flutter/material.dart';
import 'package:widget_lifcycle_example/keep_alive_example.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: KeepAliveExample());
  }
}
