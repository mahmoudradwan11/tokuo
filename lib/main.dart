import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tokuo/routes/app_routes.dart';
import 'package:tokuo/routes/route_generator.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const Tokuo());
}

class Tokuo extends StatelessWidget {
  const Tokuo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tokuo',
      initialRoute: AppRoutes.home,
      onGenerateRoute: RouteGenerator.generateRoutes,
    );
  }
}
