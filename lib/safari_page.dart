import 'package:flutter/material.dart';
import 'safari_details_page.dart';

// Safari model class
class Safari {
  final String name;
  final String image;
  final String gps;
  final double latitude;
  final double longitude;
  final String duration;
  final String difficulty;
  final String accommodation;
  final String food;
  final String guideServices;
  final String highlight;

  Safari({
    required this.name,
    required this.image,
    required this.gps,
    required this.latitude,
    required this.longitude,
    required this.duration,
    required this.difficulty,
    required this.accommodation,
    required this.food,
    required this.guideServices,
    required this.highlight
  });
}

// Safari data list
final List<Safari> safaris = [
  Safari(
    name: "Maasai Mara Safari",
    image: "assets/images/maasai_mara.jpg",
    latitude: -1.4061,
    longitude: 35.0061,
    gps: "1.4061° S, 35.0061° E",
    duration: "3–5 Days",
    difficulty: "Easy",
    accommodation: "Luxury lodges, tented camps",
    food: "Full-board meals provided",
    guideServices: "Professional safari guides included",
    highlight: "Witness the Great Migration up close 🦓🦒",
  ),
  Safari(
    name: "Amboseli National Park",
    image: "assets/images/amboseli.jpg",
    latitude: -2.6486,
    longitude: 37.2606,
    gps: "2.6486° S, 37.2606° E",
    duration: "2–4 Days",
    difficulty: "Easy",
    accommodation: "Eco-lodges, mid-range hotels",
    food: "Local and international cuisine",
    guideServices: "Guided game drives",
    highlight: "Best views of Kilimanjaro with elephants 🐘🏔️",
  ),
  Safari(
    name: "Tsavo East & West Safari",
    image: "assets/images/tsavo.jpeg",
    latitude: -3.1167,
    longitude: 38.7833,
    gps: "3.1167° S, 38.7833° E",
    duration: "4–6 Days",
    difficulty: "Medium",
    accommodation: "Safari lodges, tented camps",
    food: "Traditional Kenyan meals",
    guideServices: "Expert wildlife rangers",
    highlight: "Home to the iconic “red elephants” and Mzima Springs, famous for crystal-clear waters teeming with hippos and crocodiles."
  ),
  Safari(
    name: "Lake Nakuru Safari",
    image: "assets/images/lake_nakuru_park.jpeg",
    latitude: -0.3667,
    longitude: 36.0833,
    gps: "0.3667° S, 36.0833° E",
    duration: "1–2 Days",
    difficulty: "Easy",
    accommodation: "Hotels, guesthouses",
    food: "Buffet meals",
    guideServices: "Birdwatching and rhino tracking guides",
    highlight: "World-famous for its pink flamingos covering the shoreline and sanctuary for both black and white rhinos",
    
  ),
  Safari(
    name: "Samburu National Reserve",
    image: "assets/images/samburu.jpeg",
    latitude: 0.5333,
    longitude: 37.5167,
    gps: "0.5333° N, 37.5167° E",
    duration: "2–3 Days",
    difficulty: "Medium",
    accommodation: "Safari lodges, tented camps",
    food: "Local and international meals",
    guideServices: "Cultural tours with Samburu guides",
    highlight: "Meet the ‘Samburu Special Five’ 🦓🦒🐆",
  ),
   Safari(
  name: "Ol Pejeta Conservancy",
  image: "assets/images/Ol Pejeta Conservancy.jpeg",
  latitude: 0.0005,
  longitude: 36.9594,
  gps: "0.0005° N, 36.9594° E",
  duration: "2–3 Days",
  difficulty: "Medium",
  accommodation: "Safari lodges, tented camps",
  food: "Local and international meals served at lodges and camps",
  guideServices: "Professional safari guides, cultural tours with local communities",
  highlight: "Home to the world’s last two northern white rhinos, the largest black rhino sanctuary in East Africa, and a haven for endangered species like Grevy’s zebra and Jackson’s hartebeest.",
),

];

// Safari Page
class SafariPage extends StatelessWidget {
  const SafariPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Safaris")),
      body: ListView.builder(
        itemCount: safaris.length,
        itemBuilder: (context, index) {
          final safari = safaris[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: Image.asset(
                safari.image,
                width: 80,
                fit: BoxFit.cover,
              ),
              title: Text(safari.name),
              subtitle: Text(safari.duration),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SafariDetailsPage(safari: safari),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
