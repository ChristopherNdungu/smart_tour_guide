import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:smart_tour_guide/beach_details_page.dart';

class BeachPage extends StatelessWidget {
  const BeachPage({super.key});

  final List<Map<String, dynamic>> beaches = const [
    {
      "name": "Diani Beach",
      "location": "Kwale",
      "description": "White sand, turquoise waters, kitesurfing.",
      "image": "assets/images/diani_beach2.jpeg",
      "lat": -4.3155,
      "lng": 39.5756 
    },
    {
      "name": "Watamu Beach", 
      "location": "Kilifi",
      "description": "Coral reefs, marine life, snorkeling.",
      "image": "assets/images/watamu_beach.jpeg",
      "lat": -3.3574,
      "lng": 40.0143
    },
    {
      "name": "Nyali Beach",
      "location": "Mombasa",
      "description": "Soft sands, close to city amenities.",
      "image": "assets/images/nyali.jpg",
      "lat": -4.0369,
      "lng": 39.7139
    },
    {
      "name": "Tiwi Beach",
      "location": "Kwale",
      "description": "Quiet and secluded.",
      "image": "assets/images/tiwi_beach.jpg",
      "lat": -4.2253,
      "lng": 39.5846
    },
    {
      "name": "Lamu Beach",
      "location": "Lamu Island",
      "description": "Cultural vibes, dhow sailing, heritage sites.",
      "image": "assets/images/lamu_beach.jpg",
      "lat": -2.2710,
      "lng": 40.9020
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Beaches")),
      body: ListView.builder(
        itemCount: beaches.length,
        itemBuilder: (context, index) {
          final beach = beaches[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Image.asset(
                beach["image"],
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
              title: Text(beach["name"]),
              subtitle: Text("${beach["location"]} • ${beach["description"]}"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BeachDetailsPage(beach: beach),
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
