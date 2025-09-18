import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

class NearbyPlacesScreen extends StatefulWidget {
  const NearbyPlacesScreen({super.key});
  @override
  _NearbyPlacesScreenState createState() => _NearbyPlacesScreenState();
}

class _NearbyPlacesScreenState extends State<NearbyPlacesScreen> {
  Position? _currentPosition;
  List<Map<String, dynamic>> nearbyPlaces = [];

  final List<Map<String, dynamic>> allPlaces = [
    {
      "name": "Safari Walk",
      "category": "Activity",
      "latitude": -1.3280,
      "longitude": 36.8156,
      "image": "assets/images/karura forest.jpg"
    },
    {
      "name": "Serena Hotel",
      "category": "Hotel",
      "latitude": -1.2921,
      "longitude": 36.8219,
      "image": "assets/images/karura forest.jpg"
    },
    {
      "name": "The Junction Mall",
      "category": "Shopping",
      "latitude": -1.3000,
      "longitude": 36.7500,
      "image": "assets/images/karura forest.jpg"
    },
    {
      "name": "Amboseli National Park",
      "category": "Activity",
      "latitude": -2.6480,
      "longitude": 37.2600,
      "image": "assets/images/karura forest.jpg"
    },
    {
      "name": "Hell's Gate National Park",
      "category": "Activity",
      "location": "Naivasha",
      "highlight": "Cliffs, gorges, geothermal features; hike & bike options.",
      "image": "assets/images/hell's gate.jpeg",
      "latitude": -0.8845,
      "longitude": 36.3659,
      "difficulty": "Medium",
      "duration": "Half-day to full-day",
      "nearby": ["Naivasha Lodges", "Elsamere"],
      "food": ["Naivasha restaurants"],
      "guides": "Guides available for gorge walks",
      "tags": ["day", "adventure"]
    },
    {
      "name": "Mount Longonot",
      "category": "Activity",
      "location": "Naivasha",
      "highlight": "Volcanic crater hike with panoramic Rift Valley views.",
      "image": "assets/images/mount_longonot.jpeg",
      "latitude": -0.9115,
      "longitude": 36.4555,
      "difficulty": "Medium",
      "duration": "4–5 hours",
      "nearby": ["Naivasha Town", "Campsites at Park Gate"],
      "food": ["Naivasha eateries", "Park kiosk (limited)"],
      "guides": "Available at the park entrance",
      "tags": ["day", "family"]
    },
  ];

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error("Location services are disabled.");
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error("Location permissions are denied.");
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error("Location permissions are permanently denied.");
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    setState(() {
      _currentPosition = position;
    });

    _filterNearbyPlaces();
  }

  void _filterNearbyPlaces() {
    if (_currentPosition == null) return;

    const double radiusKm = 50.0;

    List<Map<String, dynamic>> filtered = allPlaces.where((place) {
      double distanceInMeters = Geolocator.distanceBetween(
        _currentPosition!.latitude,
        _currentPosition!.longitude,
        place["latitude"],
        place["longitude"],
      );
      double distanceInKm = distanceInMeters / 1000;

      return distanceInKm <= radiusKm;
    }).toList();

    // Sort by nearest
    filtered.sort((a, b) {
      double distA = Geolocator.distanceBetween(
        _currentPosition!.latitude,
        _currentPosition!.longitude,
        a["latitude"],
        a["longitude"],
      );
      double distB = Geolocator.distanceBetween(
        _currentPosition!.latitude,
        _currentPosition!.longitude,
        b["latitude"],
        b["longitude"],
      );
      return distA.compareTo(distB);
    });

    setState(() {
      nearbyPlaces = filtered;
    });
  }

  String _calculateDistance(double lat, double lon) {
    if (_currentPosition == null) return "";

    double distanceInMeters = Geolocator.distanceBetween(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
      lat,
      lon,
    );

    double distanceInKm = distanceInMeters / 1000;
    return "${distanceInKm.toStringAsFixed(1)} km away";
  }

  Future<void> _openInMaps(double lat, double lng) async {
    final Uri url = Uri.parse("https://www.google.com/maps/search/?api=1&query=$lat,$lng");
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nearby Places")),
      body: _currentPosition == null
          ? const Center(child: CircularProgressIndicator())
          : nearbyPlaces.isEmpty
              ? const Center(child: Text("No places found within 50 km"))
              : ListView.builder(
                  itemCount: nearbyPlaces.length,
                  itemBuilder: (context, index) {
                    final place = nearbyPlaces[index];
                    final distance = _calculateDistance(
                        place["latitude"], place["longitude"]);
                    final lat = place["latitude"];
                    final lng = place["longitude"];

                    return Card(
                      margin: const EdgeInsets.all(10),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            place["image"],
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                          ),
                        ),
                        title: Text(place["name"],
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        subtitle:
                            Text("${place["category"]} • $distance"),
                        trailing: ElevatedButton(
                          onPressed: () => _openInMaps(lat, lng),
                          child: Text("View on Map"),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
