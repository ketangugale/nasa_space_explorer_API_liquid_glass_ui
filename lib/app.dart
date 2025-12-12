import 'package:flutter/material.dart';
import 'package:nasa_space_explorer/src/pages/home_page.dart';
import 'package:nasa_space_explorer/themes/app_theme.dart';


class NasaSpaceExplorerApp extends StatelessWidget {
  const NasaSpaceExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NASA Space Explorer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const HomePage(),
    );
  }
}
