import 'package:flutter/material.dart';
import 'package:news/common/theme/app_theme.dart';
import 'package:news/screens/main_layer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,

      routes: {MainLayer.routeName: (_) => MainLayer()},
      initialRoute: MainLayer.routeName,
    );
  }
}
