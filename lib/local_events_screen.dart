import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_tour_guide/plan_provider.dart';

class LocalEventsScreen extends StatelessWidget {
  final List<Map<String, String>> events = [
    {
      'title': 'Lake Naivasha Boat Race',
      'image': 'assets/images/lake Naivasha boat race.jpeg',
      'date': '15th September 2025',
      'location': 'Lake Naivasha, Kenya',
      'description': 'A thrilling boat racing competition attracting participants from across the region.',
    },
    {
      'title': 'Cultural Festival – Maasai Mara',
      'image': 'assets/images/cultural festival - maasai mara.jpeg',
      'date': '1st October 2025',
      'location': 'Narok, Maasai Mara',
      'description': 'Celebration of Maasai culture featuring music, dance, food, and traditional ceremonies.',
    },
    {
      'title': 'Nairobi Food & Music Festival',
      'image': 'assets/images/nairobi food and music festival.jpeg',
      'date': '10th November 2025',
      'location': 'Uhuru Gardens, Nairobi',
      'description': 'A fusion of Kenyan cuisines and live performances from top local artists.',
    },
  ];

  LocalEventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Local Events"),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: events.length,
        itemBuilder: (context, index) {
          final event = events[index];
          return Card(
            margin: const EdgeInsets.all(10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  event['image']!,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(event['title']!),
              subtitle: Text(event['date']!),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EventDetailPage(
                      name: event['title']!,
                      image: event['image']!,
                      date: event['date']!,
                      location: event['location']!,
                      description: event['description']!,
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

class EventDetailPage extends StatelessWidget {
  final String name;
  final String image;
  final String date;
  final String location;
  final String description;

  const EventDetailPage({
    super.key,
    required this.name,
    required this.image,
    required this.date,
    required this.location,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: Colors.blueGrey,
        actions: [
          Consumer<PlanProvider>(
            builder: (context, provider, child) {
              final isInPlan = provider.isInPlan(name);

              return IconButton(
                icon: Icon(
                  isInPlan ? Icons.bookmark : Icons.bookmark_border,
                  color: isInPlan ? Colors.blue : Colors.grey,
                ),
                onPressed: () {
                  if (isInPlan) {
                    provider.removeFromPlan(name);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('$name removed from plan!')),
                    );
                  } else {
                    final product = {
                      "name": name,
                      "image": image,
                      "description": description,
                    };
                    provider.addToPlan(product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('$name added to plan!')),
                    );
                  }
                },
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(image, height: 200, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text("📅 Date: $date", style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 4),
                  Text("📍 Location: $location", style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 12),
                  Text(description, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.event_available),
                    label: const Text("Book / RSVP"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
