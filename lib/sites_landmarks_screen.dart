import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:smart_tour_guide/plan_provider.dart';

class SitesLandmarksScreen extends StatelessWidget {
  const SitesLandmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Sites & Landmarks",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueGrey,
      ),
      body: ListView(
        children: const [
          LandmarkCard(
            title: "Fort Jesus",
            imageUrl: "assets/images/Fort Jesus_.jpeg",
            description:
                "A UNESCO World Heritage site built by the Portuguese in the 16th century, located in Mombasa.",
            category: "Historic Site",
            latitude: -4.0615,
            longitude: 39.6731,
          ),
          LandmarkCard(
            title: "Karen Blixen Museum",
            imageUrl: "assets/images/karen blixen meuseum.jpeg",
            description:
                "Former home of the Danish author Karen Blixen, famous for 'Out of Africa'.",
            category: "Museum",
            latitude: -1.3733,
            longitude: 36.7594,
          ),
          LandmarkCard(
            title: "Uhuru Gardens",
            imageUrl: "assets/images/uhuru gardens.jpeg",
            description:
                "Kenya’s largest memorial park, commemorating independence in 1963.",
            category: "Monument Park",
            latitude: -1.3250,
            longitude: 36.7981,
          ),
          LandmarkCard(
            title: "Great Rift Valley Viewpoint",
            imageUrl: "assets/images/rift valley view point.jpg",
            description:
                "A breathtaking viewpoint overlooking the Great Rift Valley escarpment.",
            category: "Scenic Viewpoint",
            latitude: -0.6716,
            longitude: 36.4350,
          ),
        ],
      ),
    );
  }
}

class LandmarkCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final String description;
  final String category;
  final double latitude;
  final double longitude;

  const LandmarkCard({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.description,
    required this.category,
    required this.latitude,
    required this.longitude,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => LandmarkDetailPage(
              name: title,
              image: imageUrl,
              description: description,
              category: category,
              latitude: latitude,
              longitude: longitude,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.all(16),
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: AssetImage(imageUrl),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black87],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 16,
              bottom: 16,
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LandmarkDetailPage extends StatelessWidget {
  final String name;
  final String image;
  final String description;
  final String category;
  final double latitude;
  final double longitude;

  const LandmarkDetailPage({
    super.key,
    required this.name,
    required this.image,
    required this.description,
    required this.category,
    required this.latitude,
    required this.longitude,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: Colors.blueGrey,
        actions: [
          Consumer<PlanProvider>(
            builder: (context, provider, child) {
              final isInPlan = provider.isInPlan(name);

              return IconButton(
                icon: Icon(
                  isInPlan ? Icons.bookmark : Icons.bookmark_border,
                  color: isInPlan ? Colors.blue : Colors.grey,
                ),
                onPressed: () {
                  if (isInPlan) {
                    provider.removeFromPlan(name);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('$name removed from plan!')),
                    );
                  } else {
                    final product = {
                      "name": name,
                      "image": image,
                      "description": description,
                    };
                    provider.addToPlan(product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('$name added to plan!')),
                    );
                  }
                },
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                image,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 16),

            // Details
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      )),
                  const SizedBox(height: 8),
                  Text(
                    category,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(description,
                      style: const TextStyle(fontSize: 16, height: 1.4)),
                  const SizedBox(height: 20),

                  // Map Section
                  const Text(
                    "Location",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueGrey),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 250,
                    child: GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: LatLng(latitude, longitude),
                        zoom: 14,
                      ),
                      markers: {
                        Marker(
                          markerId: const MarkerId("landmarkLocation"),
                          position: LatLng(latitude, longitude),
                          infoWindow: InfoWindow(title: name),
                        )
                      },
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
