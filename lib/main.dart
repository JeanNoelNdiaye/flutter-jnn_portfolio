/* import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mon Portfolio',
      theme: AppTheme.lightTheme,
      home: const HomePage(),
    );
  }
}
 */


import 'package:flutter/material.dart';
import 'pages/profil_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portfolio Flutter',
      theme: AppTheme.theme, // <- On importe le thème global
      home: const ProfilPage(),
    );
  }
}
