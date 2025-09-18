import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:smart_tour_guide/plan_provider.dart';
import'safari_page.dart'; // <-- your Safari class

class SafariDetailsPage extends StatefulWidget {
  final Safari safari;
  const SafariDetailsPage({super.key, required this.safari});

  @override
  State<SafariDetailsPage> createState() => _SafariDetailsPageState();
}

class _SafariDetailsPageState extends State<SafariDetailsPage> {
  LatLng? currentPosition;
  late final LatLng safariLatLng;
  final List<LatLng> polylineCoordinates = [];
  Map<PolylineId, Polyline> polylines = {};

  // TODO: store securely
  static const String kMapsApiKey = "AIzaSyD7UGNEpxEqtMgMYzeRWI5dXelWzP4jYyk";

  @override
  void initState() {
    super.initState();
    safariLatLng = LatLng(widget.safari.latitude, widget.safari.longitude);
    _getCurrentLocation().then(
      (_) => {
        _getRoute().then(
          (_) => {generatePolylineFromPoints(polylineCoordinates)},
        )
      },
    );
  }

  Future<void> _getCurrentLocation() async {
    final permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      setState(() => currentPosition = null);
      return;
    }

    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 0,
      ),
    );

    setState(() {
      currentPosition = LatLng(position.latitude, position.longitude);
    });

    await _getRoute();
  }

  Future<void> _getRoute() async {
    if (currentPosition == null) return;

    final polylinePoints = PolylinePoints(apiKey: kMapsApiKey);

    final response = await polylinePoints.getRouteBetweenCoordinatesV2(
      request: RoutesApiRequest(
        origin: PointLatLng(
            currentPosition!.latitude, currentPosition!.longitude),
        destination: PointLatLng(safariLatLng.latitude, safariLatLng.longitude),
        travelMode: TravelMode.driving,
        routingPreference: RoutingPreference.trafficAware,
      ),
    );

    if (!mounted) return;
    if (response.routes.isNotEmpty) {
      final route = response.routes.first;
      final pts = route.polylinePoints ?? [];
      setState(() {
        polylineCoordinates
          ..clear()
          ..addAll(pts.map((p) => LatLng(p.latitude, p.longitude)));
      });
    }
  }

  void generatePolylineFromPoints(List<LatLng> polylineCoordinates) {
    PolylineId id = const PolylineId("Poly");
    Polyline polyline = Polyline(
        polylineId: id, color: Colors.blue, points: polylineCoordinates, width: 5);
    setState(() {
      polylines[id] = polyline;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: Text(widget.safari.name),
  actions: [
    Consumer<PlanProvider>(
      builder: (context, provider, child) {
        final isInPlan = provider.isInPlan(widget.safari.name);

        return IconButton(
          icon: Icon(
            isInPlan ? Icons.bookmark : Icons.bookmark_border,
            color: isInPlan ? Colors.blue : Colors.grey,
          ),
          onPressed: () {
            if (isInPlan) {
              provider.removeFromPlan(widget.safari.name);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${widget.safari.name} removed from plan!'),
                ),
              );
            } else {
              final product = {
                "name": widget.safari.name,
                "image": widget.safari.image, 
                "description": widget.safari.highlight,
              };
              provider.addToPlan(product);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${widget.safari.name} added to plan!'),
                ),
              );
            }
          },
        );
      },
    ),
  ],
),

      body: Column(
        children: [
          Image.asset(
            widget.safari.image,
            width: double.infinity,
            height: 300,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              widget.safari.highlight,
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
                _InfoChip(icon: Icons.flag, label: "Difficulty: ${widget.safari.difficulty}"),
                _InfoChip(icon: Icons.timer, label: "Duration: ${widget.safari.duration}"),
                _InfoChip(icon: Icons.hotel, label: widget.safari.accommodation),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: currentPosition == null
                ? const Center(child: CircularProgressIndicator())
                : GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: safariLatLng,
                      zoom: 14,
                    ),
                    markers: {
                      Marker(
                        markerId: const MarkerId("safari"),
                        position: safariLatLng,
                        infoWindow: InfoWindow(
                          title: widget.safari.name,
                          snippet: widget.safari.gps,
                        ),
                      ),
                      Marker(
                        markerId: const MarkerId("current"),
                        position: currentPosition!,
                        infoWindow: const InfoWindow(title: "You are here"),
                      ),
                    },
                    polylines: Set<Polyline>.of(polylines.values),
                  ),
          ),
          const SizedBox(height: 16),

          // Food & Accommodation section
          _Section(
            title: "Accommodation & Food",
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Accommodation: ${widget.safari.accommodation}",
                    style: const TextStyle(fontSize: 14)),
                const SizedBox(height: 6),
                Text("Food: ${widget.safari.food}",
                    style: const TextStyle(fontSize: 14)),
              ],
            ),
          ),

          // Guide services
          _Section(
            title: "Guide Services",
            child: Text(
              widget.safari.guideServices,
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

  const _InfoChip({Key? key, required this.icon, required this.label}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 18, color: Colors.teal),
      label: Text(label, style: const TextStyle(fontSize: 14)),
      backgroundColor: Colors.grey[200],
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
            mainAxisAlignment: MainAxisAlignment.start,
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
