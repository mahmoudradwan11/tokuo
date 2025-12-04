import 'package:flutter/material.dart';

class FamilyScreen extends StatelessWidget {
  const FamilyScreen({super.key, required this.title,required this.backColor});
  final String title;
  final Color backColor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: backColor,
        centerTitle: true,
        title:  Text(
          title, style: TextStyle(color: Colors.white),),
      ),
    );
  }
}
