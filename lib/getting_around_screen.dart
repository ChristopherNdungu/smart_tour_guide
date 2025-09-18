import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class GettingAroundScreen extends StatelessWidget {
  final List<Map<String, dynamic>> transportOptions = [
    {
      "name": "Uber",
      "image": "assets/images/uber.jpg",
      "description": "Book rides quickly with Uber.",
      "bookingUrl": "https://m.uber.com/",
      "latitude": -1.286389,
      "longitude": 36.817223,
    },
    {
      "name": "Bolt",
      "image": "assets/images/bolt.jpeg",
      "description": "Affordable rides with Bolt.",
      "bookingUrl": "https://bolt.eu/en-ke/",
      "latitude": -1.2921,
      "longitude": 36.8219,
    },
    {
      "name": "Flights",
      "image": "assets/images/flights2.jpg",
      "description": "Find and book affordable flights.",
      "bookingUrl": "https://www.skyscanner.net/",
      "latitude": -1.3191,
      "longitude": 36.9278,
    },
    {
      "name": "SGR Train",
      "image": "assets/images/sgr.jpeg",
      "description": "Book Madaraka Express tickets.",
      "bookingUrl": "https://metickets.krc.co.ke/",
      "latitude": -1.3217,
      "longitude": 36.8278,
    },
    {
      "name": "Bus Services",
      "image": "assets/images/bus2.jpeg",
      "description": "Reserve seats with top bus operators.",
      "bookingUrl": "https://www.easycoach.co.ke/",
      "latitude": -1.3032,
      "longitude": 36.8219,
    },
    {
      "name": "Car Rentals",
      "image": "assets/images/car rental.jpg",
      "description": "Hire cars for convenience.",
      "bookingUrl": "https://www.europcar.com/",
      "latitude": -1.2833,
      "longitude": 36.8167,
    },
  ];

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not open $url';
    }
  }

  Future<void> _openMap(double lat, double lng) async {
    final uri = Uri.parse("https://www.google.com/maps/search/?api=1&query=$lat,$lng");
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not open map.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Getting Around"),
      ),
      body: ListView.builder(
        itemCount: transportOptions.length,
        itemBuilder: (context, index) {
          final transport = transportOptions[index];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 5,
            margin: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.asset(
                    transport['image'],
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        transport['name'],
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 5),
                      Text(transport['description']),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () => _openUrl(transport['bookingUrl']),
                            icon: Icon(Icons.link),
                            label: Text("Book Now"),
                          ),
                          ElevatedButton.icon(
                            onPressed: () => _openMap(
                              transport['latitude'],
                              transport['longitude'],
                            ),
                            icon: Icon(Icons.map),
                            label: Text("View on Map"),
                          ),
                          IconButton(
                            icon: Icon(Icons.favorite_border),
                            onPressed: () {
                              // TODO: Add to favourites logic
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("${transport['name']} added to favourites")),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
