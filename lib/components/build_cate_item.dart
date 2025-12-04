import 'package:flutter/material.dart';

class BuildCategoryItem extends StatelessWidget {
  BuildCategoryItem({
    this.categoryName,
    this.categoryColor,
    required this.tapFunction,
    super.key,
  });
  String? categoryName;
  Color? categoryColor;
  VoidCallback? tapFunction;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: tapFunction,
      child: Container(
        padding: EdgeInsets.only(left: 24),
        alignment: Alignment.centerLeft,
        height: 65,
        width: double.infinity,
        color: categoryColor!,
        child: Text(
          categoryName!,
          style: TextStyle(color: Colors.white, fontSize: 25),
        ),
      ),
    );
  }
}
