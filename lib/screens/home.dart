import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:tokuo/components/build_cate_item.dart';
import 'package:tokuo/routes/app_routes.dart';
import 'package:tokuo/routes/route_generator.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: const Text('Home', style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: [
          BuildCategoryItem(
            categoryName: 'Numbers',
            categoryColor: HexColor('0xFF1565C0'),
            tapFunction: () {
              Navigator.pushNamed(
                context,
                AppRoutes.numbers,
                arguments:Data(
                  color: HexColor('0xFF1565C0'),
                  title: 'Numbers',
                ),
              );
            },
          ),
          BuildCategoryItem(
            categoryName: 'Family',
            categoryColor: Colors.teal,
            tapFunction: () {
              Navigator.pushNamed(
                context,
                AppRoutes.family,
                arguments:Data(title: 'Family', color: Colors.teal),
              );
            },
          ),
          BuildCategoryItem(
            categoryName: 'Colors',
            categoryColor: HexColor('0xFF607D8B'),
            tapFunction: () {
              Navigator.pushNamed(
                context,
                AppRoutes.colors,
                arguments: Data(
                  title: 'Colors',
                  color: HexColor('0xFF607D8B'),
                ),
              );
            },
          ),
          BuildCategoryItem(
            categoryName: 'Phrases',
            categoryColor: HexColor('0xFFFF8A65'),
            tapFunction: () {
              Navigator.pushNamed(
                context,
                AppRoutes.phrases,
                arguments: Data(
                  title: 'Phrases',
                  color: HexColor('0xFFFF8A65'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
