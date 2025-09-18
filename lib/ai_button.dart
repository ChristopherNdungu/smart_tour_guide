import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:smart_tour_guide/app_scaffold.dart';

class AiButton extends StatefulWidget {
  const AiButton({super.key});

  @override
  State<AiButton> createState() => _AiButtonState();
}

class _AiButtonState extends State<AiButton> {
  Future<List<dynamic>> getRecommendations(
      double lat, double lon, double budget, String category, double alpha) async {
    final url = Uri.parse("http://127.0.0.1:8000/recommend"); 
    // Use 127.0.0.1 for Flutter Web on Chrome
    // On Android Emulator use 10.0.2.2

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "lat": lat,
        "lon": lon,
        "budget": budget,
        "category": category,
        "alpha": alpha,
      }),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      return decoded["results"]; // unwrap results
    } else {
      throw Exception("Failed to fetch recommendations: ${response.statusCode}");
    }
  }

  late Future<List<dynamic>>? _futureResults;

  @override
  void initState() {
    super.initState();
    _futureResults = null;
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'AI Suggestion',
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _futureResults = getRecommendations(
                    -1.286389, // Nairobi lat
                    36.817223, // Nairobi lon
                    100,       // budget
                    "Wildlife",
                    0.6,
                  );
                });
              },
              child: const Text("Get Recommendations"),
            ),
            const SizedBox(height: 20),
            _futureResults == null
                ? const Text("Press the button to fetch recommendations")
                : Expanded(
                    child: FutureBuilder<List<dynamic>>(
                      future: _futureResults,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const CircularProgressIndicator();
                        } else if (snapshot.hasError) {
                          return Text("Error: ${snapshot.error}");
                        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                          return const Text("No recommendations found");
                        } else {
                          final results = snapshot.data!;
                          return ListView.builder(
                            itemCount: results.length,
                            itemBuilder: (context, index) {
                              final place = results[index];
                              return Card(
                                margin: const EdgeInsets.all(10),
                                child: ListTile(
                                  leading: Image.asset(
  "assets/images/karura_forest.jpg",
  width: 60,
  height: 60,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) =>
                                        const Icon(Icons.image_not_supported),
                                  ),
                                  title: Text(place["name"]),
                                  subtitle: Text(
                                    "${place["description"]}\n"
                                    "City: ${place["city"]} | Cost: ${place["cost"]} ${place["currency"]}\n"
                                    "Rating: ${place["rating"]} | Best time: ${place["best_time"]}",
                                  ),
                                  isThreeLine: true,
                                ),
                              );
                            },
                          );
                        }
                      },
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
