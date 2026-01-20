import 'package:flutter/material.dart';
import 'package:tokuo/routes/app_routes.dart';
import 'package:tokuo/screens/colors.dart';
import 'package:tokuo/screens/family.dart';
import 'package:tokuo/screens/home.dart';
import 'package:tokuo/screens/numbers.dart';
import 'package:tokuo/screens/phrases.dart';

class RouteGenerator {
  static Route<dynamic> generateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case AppRoutes.numbers:
        final args = settings.arguments as Data;
        return MaterialPageRoute(
          builder: (_) =>
              NumbersScreen(title: args.title, backColor: args.color),
        );
      case AppRoutes.family:
        final args = settings.arguments as Data;
        return MaterialPageRoute(
          builder: (_) =>
              FamilyScreen(title: args.title, backColor: args.color),
        );
      case AppRoutes.colors:
        final args = settings.arguments as Data;
        return MaterialPageRoute(
          builder: (_) =>
              ColorsScreen(title: args.title, backColor: args.color),
        );
      case AppRoutes.phrases:
        final args = settings.arguments as Data;
        return MaterialPageRoute(
          builder: (_) =>
              PhrasesScreen(title: args.title, backColor: args.color),
        );
      default:
        return unDefinedRoute();
    }
  }

  static Route<dynamic> unDefinedRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('NotFound')),
        body: const Center(child: Text('No Page')),
      ),
    );
  }
}
class Data{
  final String title;
  final Color color;
  Data({required this.title, required this.color});
}
