import 'package:flutter/material.dart';
import 'package:smart_tour_guide/app_scaffold.dart';
import 'package:smart_tour_guide/local_events_screen.dart';
import 'package:smart_tour_guide/nearby_places_screen.dart';
import 'package:smart_tour_guide/outdoor_activities_page.dart';
import 'package:smart_tour_guide/restaurant_screen.dart';
import 'package:smart_tour_guide/shopping_screen.dart';
import 'package:smart_tour_guide/sites_landmarks_screen.dart';
import 'package:smart_tour_guide/things_to_do.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
        title: 'Things To Do',
        //leading: Builder(builder: (context) => IconButton(onPressed: () => Scaffold.of(context).openDrawer(), icon: const Icon(Icons.menu))),
      
      body: ListView.builder(itemCount: products.length, itemBuilder: (context, index) {
        final product = products[index];
        return ProductCard(
          title: product['title'] as String,
          imageUrl: product['imageUrl'] as String,
          onTap: () {
            if (index == 0) {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const OutdoorActivitiesPage()));
            }
            if (index == 1) {
              Navigator.push(context, MaterialPageRoute(builder: (_) =>  RestaurantsScreen()));
            }
            if (index == 2) {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ShoppingScreen()));
            }
            if (index == 3) {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SitesLandmarksScreen()));
            }
            if (index == 4) {
              Navigator.push(context, MaterialPageRoute(builder: (_) =>  LocalEventsScreen()));
            }
            if (index == 5) {
              Navigator.push(context, MaterialPageRoute(builder: (_) =>  NearbyPlacesScreen()));
            }
          },
        );
      }),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String title;
  final String imageUrl;          // <‑‑ just give it an image
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(20),
        height: 220,                           // give it some height
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(imageUrl),    
            fit: BoxFit.cover,                 
          ),
        ),
        child: Stack( children: [                      
            // gradient so white text stays readable
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent,Colors.black,],
                  ),
                ),
              ),
            ),
            // title text at bottom‑left
            Positioned(left: 16,bottom: 16,
              child: Text(title,style: const TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
