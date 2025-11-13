import 'package:breakfast_ui/pages/break_fast_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Breakfast UI",
      debugShowCheckedModeBanner: false,
      //debugShowMaterialGrid: true,
      theme: ThemeData(useMaterial3: true, fontFamily: "Roboto"),
      home: BreakFastPage(),
    );
  }
}
