import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:smart_tour_guide/apikey.dart';
import 'package:smart_tour_guide/plan_provider.dart';


class BeachDetailsPage extends StatefulWidget {
  final Map<String, dynamic> beach;
  const BeachDetailsPage({super.key, required this.beach});

  @override
  State<BeachDetailsPage> createState() => _BeachDetailsPageState();
}

class _BeachDetailsPageState extends State<BeachDetailsPage> {
  LatLng? currentPosition;
  late final LatLng beachLatLng;
  final List<LatLng> polylineCoordinates = [];

  Map<PolylineId, Polyline> polylines = {};

  // TODO: store securely
  String kMapsApiKey = Apikey.mapsApiKey;

  @override
  void initState() {
    super.initState();
    beachLatLng = LatLng(widget.beach["lat"], widget.beach["lng"]);
    _getCurrentLocation().then((_) => {_getRoute().then((coordinates) => {generatePolylineFromPoints(polylineCoordinates)})});
    
  }

  Future<void> _getCurrentLocation() async {
    final permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      // no location – skip route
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

    await _getRoute(); // fetch the route after we have a position
  }

  /// Option A: Legacy Directions API (simpler, works fine)
  Future<void> _getRoute() async {
    if (currentPosition == null) return;
  
    final polylinePoints = PolylinePoints(apiKey: kMapsApiKey);
  
    final response = await polylinePoints.getRouteBetweenCoordinatesV2(
      request: RoutesApiRequest(
        origin: PointLatLng(currentPosition!.latitude, currentPosition!.longitude),
        destination: PointLatLng(beachLatLng.latitude, beachLatLng.longitude),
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


  Future<List<LatLng>> getPolylinePoints() async {
    List<LatLng> polylineCoordinates = [];
    PolylinePoints polylinePoints = PolylinePoints(apiKey: kMapsApiKey);
    final response = await polylinePoints.getRouteBetweenCoordinatesV2(
      request: RoutesApiRequest( 
      origin:PointLatLng(currentPosition!.latitude, currentPosition!.longitude),
      destination: PointLatLng(beachLatLng.latitude, beachLatLng.longitude),
      travelMode: TravelMode.bicycling,
      ));
      if (response.routes.isNotEmpty) {
        final route = response.routes.first;
  final pts = route.polylinePoints ?? []; // List<PointLatLng>
  setState(() {
    polylineCoordinates
      ..clear()
      ..addAll(pts.map((p) => LatLng(p.latitude, p.longitude)));
        });
      } else {
        print(response.errorMessage);
      }
      return polylineCoordinates;
  }

  void generatePolylineFromPoints(List<LatLng> polylineCoordinates) async {
    PolylineId id = PolylineId("Poly");
    Polyline polyline = Polyline(polylineId: id, color: Colors.blue, points: polylineCoordinates, width: 5);
    setState(() {
      polylines[id] = polyline;
    });
  } 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: Text(widget.beach["name"]),
  actions: [
    Consumer<PlanProvider>(
      builder: (context, provider, child) {
        final isInPlan = provider.isInPlan(widget.beach['name']);

        return IconButton(
          icon: Icon(
            isInPlan ? Icons.bookmark : Icons.bookmark_border,
            color: isInPlan ? Colors.blue : Colors.grey,
          ),
          onPressed: () {
            if (isInPlan) {
              provider.removeFromPlan(widget.beach['name']);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${widget.beach['name']} removed from plan!')),
              );
            } else {
              final product = {
                "name": widget.beach['name'],
                "image": widget.beach['image'], 
                "description": widget.beach['description'],
              };
              provider.addToPlan(product);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${widget.beach['name']} added to plan!')),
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
            widget.beach["image"],
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              widget.beach["description"],
              style: const TextStyle(fontSize: 16),
            ),
          ),
          Expanded(
            child: currentPosition == null
                ? const Center(child: CircularProgressIndicator())
                : GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: beachLatLng,
                      zoom: 14,
                    ),
                    markers: {
                      Marker(
                        markerId: const MarkerId("beach"),
                        position: beachLatLng,
                        infoWindow: InfoWindow(
                          title: widget.beach["name"],
                          snippet: widget.beach["location"], 
                        ),
                      ),
                      Marker(
                        markerId: const MarkerId("current"),
                        position: currentPosition!,
                        infoWindow: const InfoWindow(title: "You are here"),
                      ),
                    },
                    // polylines: {
                    //   Polyline(
                    //     polylineId: const PolylineId("route"),
                    //     points: polylineCoordinates, // use fetched route
                    //     color: Colors.blue,
                    //     width: 5,
                    //   )
                    // },
                    polylines: Set<Polyline>.of(polylines.values),
//                     onMapCreated: (controller) {
//   if (polylineCoordinates.length > 1) {
//     LatLngBounds bounds = LatLngBounds(
//       southwest: LatLng(
//         polylineCoordinates.map((p) => p.latitude).reduce((a, b) => a < b ? a : b),
//         polylineCoordinates.map((p) => p.longitude).reduce((a, b) => a < b ? a : b),
//       ),
//       northeast: LatLng(
//         polylineCoordinates.map((p) => p.latitude).reduce((a, b) => a > b ? a : b),
//         polylineCoordinates.map((p) => p.longitude).reduce((a, b) => a > b ? a : b),
//       ),
//     );
//     controller.animateCamera(CameraUpdate.newLatLngBounds(bounds, 50));
//   } else {
//     // fallback: just move to beach if no route points yet
//     controller.animateCamera(CameraUpdate.newLatLng(beachLatLng));
//   }
// },

                  ),
          ),
        ],
      ),
    );
  }
}
