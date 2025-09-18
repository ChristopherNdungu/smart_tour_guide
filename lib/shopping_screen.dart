import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:smart_tour_guide/plan_provider.dart';

class ShoppingScreen extends StatelessWidget {
  const ShoppingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Shopping",style: TextStyle(fontWeight: FontWeight.bold),),
        backgroundColor: Colors.green,
        
      ),
      body: ListView(
        children: const [
          ShoppingCard(
            title: "Maasai Market",
            imageUrl: "assets/images/maasai market.jpg",
            description: "A vibrant open-air market with Maasai crafts, jewelry, and souvenirs.",
            price: 0.0,
      category: "Cultural Market",
      latitude: -1.2921,
      longitude: 36.8219,
          ),
          ShoppingCard(
            title: "Village Market",
            imageUrl: "assets/images/mall.jpg",
            description: "An upscale shopping mall with boutiques, food courts, and entertainment.",
            price: 0.0,
      category: "Mall",
      latitude: -1.2341,
      longitude: 36.8148,
          ),
          ShoppingCard(
            title: "Two Rivers Mall",
            imageUrl: "assets/images/two rivers mall.jpeg",
            description: "East Africa’s largest mall with global brands and family fun spots.",
            price: 0.0,
      category: "Luxury Mall",
      latitude: -1.2105,
      longitude: 36.7936,
          ),
          ShoppingCard(
            title: "Galleria Mall",
            imageUrl: "assets/images/galleria mall.jpeg",
            description: "A cozy mall perfect for casual shopping, dining, and relaxing.",
            price: 0.0,
      category: "Shopping Mall",
      latitude: -1.3671,
      longitude: 36.7597,
          ),
        ],
      ),
    );
  }
}

class ShoppingCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final String description;
  final double price;
  final String category;
  final double latitude;
  final double longitude;

  const ShoppingCard({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.description,
    required this.price,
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
            builder: (_) => ShoppingDetailPage(
              name: title,
              image: imageUrl,
              description: description,
              price: price,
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

class ShoppingDetailPage extends StatelessWidget {
  final String name;
  final String image;
  final String description;
  final double price;
  final String category;
  final double latitude;
  final double longitude;

  const ShoppingDetailPage({
    super.key,
    required this.name,
    required this.image,
    required this.description,
    required this.price,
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
            // Shopping image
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

            // Details section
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
                  const SizedBox(height: 16),
                  Text("Price: \$${price.toStringAsFixed(2)}",
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal)),
                  const SizedBox(height: 20),

                  // Map Section
                  const Text(
                    "Store Location",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal),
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
                          markerId: const MarkerId("shopLocation"),
                          position: LatLng(latitude, longitude),
                          infoWindow: InfoWindow(title: name),
                        )
                      },
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Add to Cart Button
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("$name added to cart!")),
                        );
                      },
                      icon: const Icon(Icons.shopping_cart),
                      label: const Text("Add to Cart"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}