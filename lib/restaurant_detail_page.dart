import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import 'package:smart_tour_guide/plan_provider.dart';
import 'package:url_launcher/url_launcher.dart';


class RestaurantDetailPage extends StatefulWidget {
  final String name;
  final String image;
  final String description;
  final double latitude;
  final double longitude;
  final String bookingUrl;

  const RestaurantDetailPage({
    super.key,
    required this.name,
    required this.image,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.bookingUrl
  });

  @override
  State<RestaurantDetailPage> createState() => _RestaurantDetailPageState();
}

class _RestaurantDetailPageState extends State<RestaurantDetailPage> {
  bool isFavourite = false;
  double _rating = 0;
  GoogleMapController? _mapController;

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
        actions: [
          IconButton(
  icon: Icon(
    Provider.of<PlanProvider>(context).isInPlan(widget.name)
        ? Icons.bookmark
        : Icons.bookmark_border,
    color: Provider.of<PlanProvider>(context).isInPlan(widget.name)
        ? Colors.blue
        : Colors.grey,
  ),
  onPressed: () {
    final provider = Provider.of<PlanProvider>(context, listen: false);
    final isInPlan = provider.isInPlan(widget.name);

    if (isInPlan) {
      provider.removeFromPlan(widget.name);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${widget.name} removed from plan!')),
      );
    } else {
      final product = {
        "name": widget.name,
        "image": widget.image,
        "description": widget.description,
      };
      provider.addToPlan(product);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${widget.name} added to plan!')),
      );
    }
  },
)
        ],
      ),
      body: ListView(
        children: [
          Image.network(widget.image, height: 200, width: double.infinity, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(widget.description, style: const TextStyle(fontSize: 16)),
          ),
          const SizedBox(height: 10),

          // ⭐ Rating System
          Center(
            child: RatingBar.builder(
              initialRating: _rating,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              itemSize: 40,
              itemBuilder: (context, _) => const Icon(Icons.star, color: Colors.amber),
              onRatingUpdate: (rating) {
                setState(() {
                  _rating = rating;
                });
              },
            ),
          ),
          const SizedBox(height: 20),

          // 🗺️ Map Section
          SizedBox(
            height: 250,
            child: GoogleMap(
              onMapCreated: (controller) => _mapController = controller,
              initialCameraPosition: CameraPosition(
                target: LatLng(widget.latitude, widget.longitude),
                zoom: 14,
              ),
              markers: {
                Marker(
                  markerId: const MarkerId("restaurantLocation"),
                  position: LatLng(widget.latitude, widget.longitude),
                  infoWindow: InfoWindow(title: widget.name),
                ),
              },
            ),
          ),
          const SizedBox(height: 20),

          // 📅 Booking System
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
  onPressed: () async {
  final Uri uri = Uri.parse(widget.bookingUrl);
  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Could not launch ${widget.bookingUrl}")),
    );
  }
},
  child: Text("Book Now"),
),
          ),
        ],
      ),
    );
  }
}
