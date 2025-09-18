import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:smart_tour_guide/plan_provider.dart';

class HikingDetailsPage extends StatelessWidget {
  final Map<String, dynamic> hike;
  const HikingDetailsPage({super.key, required this.hike});

  @override
  Widget build(BuildContext context) {
    final LatLng latLng = LatLng(hike["lat"], hike["lng"]);

    return Scaffold(
      appBar: AppBar(
    title: Text(hike["name"]),
    actions: [
      Consumer<PlanProvider>(
        builder: (context, provider, child) {
          final isInPlan = provider.isInPlan(hike['name']);

          return IconButton(
            icon: Icon(
              isInPlan ? Icons.bookmark : Icons.bookmark_border,
              color: isInPlan ? Colors.blue : Colors.grey,
            ),
            onPressed: () {
              if (isInPlan) {
                provider.removeFromPlan(hike['name']);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${hike['name']} removed from plan!')),
                );
              } else {
                final product = {
                  "name": hike['name'],
                  "image": hike['image'], 
                  "description": hike['description'],
                };
                provider.addToPlan(product);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${hike['name']} added to plan!')),
                );
              }
            },
          );
        },
      ),
    ],
  ),
      body: ListView(
        children: [
          // Photo
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.asset(
              hike["image"],
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: Colors.grey.shade200,
                child: const Center(child: Icon(Icons.image_not_supported)),
              ),
            ),
          ),

          // Summary
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              hike["description"],
              style: const TextStyle(fontSize: 16),
            ),
          ),

          // Quick info chips
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _InfoChip(icon: Icons.flag, label: "Difficulty: ${hike["difficulty"]}"),
                _InfoChip(icon: Icons.timer, label: "Duration: ${hike["duration"]}"),
                _InfoChip(icon: Icons.place, label: hike["location"]),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Map
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                height: 240,
                child: GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: latLng,
                    zoom: 13,
                  ),
                  markers: {
                    Marker(
                      markerId: const MarkerId("hike"),
                      position: latLng,
                      infoWindow: InfoWindow(
                        title: hike["name"],
                        snippet: hike["location"],
                      ),
                    ),
                  },
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: true,
                  tiltGesturesEnabled: true,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Nearby accommodation/food
          _Section(
            title: "Nearby Accommodation & Food",
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Bullets(items: List<String>.from(hike["nearby"] ?? [])),
                const SizedBox(height: 6),
                _Bullets(
                  title: "Food:",
                  items: List<String>.from(hike["food"] ?? []),
                ),
              ],
            ),
          ),

          // Guide services
          _Section(
            title: "Guide Services",
            child: Text(
              (hike["guides"] ?? "Guide information unavailable").toString(),
              style: const TextStyle(fontSize: 14),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;
  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _Bullets extends StatelessWidget {
  final String? title;
  final List<String> items;
  const _Bullets({this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Text("—");
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(title!,
                style:
                    const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          ),
        ...items.map(
          (e) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              children: [
                const Icon(Icons.circle, size: 6),
                const SizedBox(width: 8),
                Expanded(child: Text(e)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
