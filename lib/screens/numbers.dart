import 'package:flutter/material.dart';
import 'package:tokuo/Lists/numbers.dart';
import 'package:tokuo/components/build_sperated_list.dart';

class NumbersScreen extends StatelessWidget {
  const NumbersScreen({
    super.key,
    required this.title,
    required this.backColor,
  });
  final String title;
  final Color backColor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: backColor,
        centerTitle: true,
        title: Text(title, style: TextStyle(color: Colors.white)),
      ),
      body: BuildSperatedList(list: numbers),
    );
  }
}
