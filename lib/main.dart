import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:smart_tour_guide/landing_screen.dart';
import 'package:smart_tour_guide/plan_provider.dart';


Future<void> main() async {
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PlanProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Smart Tour Guide',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home:LandingScreen(),
      ),
    );
  }
}
