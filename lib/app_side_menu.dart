import 'package:flutter/material.dart';
import 'package:smart_tour_guide/add_to_plan_screen.dart';
import 'package:smart_tour_guide/ai_button.dart';
import 'package:smart_tour_guide/getting_around_screen.dart';
import 'package:smart_tour_guide/home_page.dart';
import 'package:smart_tour_guide/landing_screen.dart';
import 'package:smart_tour_guide/photo_gallery_page.dart';

class AppSideMenu extends StatelessWidget {
  const AppSideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // optional header
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.blueGrey),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Icon(Icons.travel_explore, size: 48, color: Colors.white),
                SizedBox(height: 8),
                Text('Smart Tour Guide',
                    style: TextStyle(color: Colors.white, fontSize: 20)),
              ],
            ),
          ),

          // menu items
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home Page'),
            onTap: () {
              Navigator.pop(context); // close drawer
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LandingScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.local_activity_rounded),
            title: const Text('Things To Do'),
            onTap: () {
              Navigator.pop(context); // close drawer
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HomePage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.map),
            title: const Text('Getting Around'),
            onTap: () {
              Navigator.pop(context); // close drawer
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => GettingAroundScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.bookmark),
            title: const Text('My Plans'),
            onTap: () {
              Navigator.pop(context); // close drawer
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AddToPlanScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: const Text('Photo Gallery'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => PhotoGalleryPage()),
              );
            },
          ),
          // ListTile(
          //   leading: const Icon(Icons.computer),
          //   title: const Text('AI Suggestion'),
          //   onTap: () {
          //     Navigator.pop(context);
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(builder: (_) => AiButton()),
          //     );
          //   },
          // ),
        ],
      ),
    );
  }
}