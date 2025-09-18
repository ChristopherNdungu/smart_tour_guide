import 'package:flutter/material.dart';
import 'package:smart_tour_guide/app_side_menu.dart';

class AppScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  const AppScaffold({super.key,
  required this.title,
  required this.body
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppSideMenu(),         // ← one drawer for all pages
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: body,
    );
  }
}