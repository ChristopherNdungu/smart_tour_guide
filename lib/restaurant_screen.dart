import 'package:flutter/material.dart';
import 'package:smart_tour_guide/restaurant_detail_page.dart';

class RestaurantsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> restaurants = [
    {
      "name": "Carnivore Restaurant",
      "image": "assets/images/canivore restaurant.jpeg",
      "description": "Famous for its all-you-can-eat BBQ meats served on skewers.",
      "location": "Nairobi, Kenya",
      "latitude": -1.3191,
      "longitude": 36.8155,
      "bookingUrl": "https://www.carnivore.co.ke/reservations"
    },
    {
      "name": "Talisman Restaurant",
      "image": "assets/images/talisman restaurant.jpg",
      "description": "A fusion of African, European, and Asian cuisines in a cozy setting.",
      "location": "Karen, Nairobi",
      "latitude": -1.3290,
      "longitude": 36.7209,
      "bookingUrl": "https://talismanrestaurant.com/book-a-table"

    },
    {
      "name": "K1 Klub House",
      "image": "assets/images/k1 klub house.jpg",
      "description": "Trendy bar with live music, street food, and nightlife vibes.",
      "location": "Parklands, Nairobi",
      "latitude": -1.2667,
      "longitude": 36.8110,
      "bookingUrl": "https://k1klubhouse.co.ke/reservations"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Restaurants & Bars"),
      ),
      body: ListView.builder(
        itemCount: restaurants.length,
        itemBuilder: (context, index) {
          final item = restaurants[index];
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: Image.network(
                item["image"]!,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
              title: Text(item["name"]!),
              subtitle: Text(item["description"]!),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RestaurantDetailPage(
                      name: item["name"]!,
                      image: item["image"]!,
                      description: item["description"]!,
                      latitude: item['latitude'],
                      longitude: item["longitude"],
                      bookingUrl: item["bookingUrl"]
                    ),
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
