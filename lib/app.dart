import 'package:flutter/material.dart';
import 'package:flutter_widgets/pages/numbergeneratorgame_page.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NumbergeneratorgamePage(),
    );
  }
}