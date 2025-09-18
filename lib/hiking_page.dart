import 'package:flutter/material.dart';
import 'package:smart_tour_guide/hiking_details_page.dart';

class HikingPage extends StatefulWidget {
  const HikingPage({super.key});

  @override
  State<HikingPage> createState() => _HikingPageState();
}

class _HikingPageState extends State<HikingPage> {
  // Filters
  final Set<String> _activeFilters = {}; // "day", "multi", "family", "adventure"
  final TextEditingController _searchCtrl = TextEditingController();

  // Data (same style as your Beach page, with extra fields)
  final List<Map<String, dynamic>> hikes = const [
    {
      "name": "Mount Longonot",
      "location": "Naivasha",
      "description": "Volcanic crater hike with panoramic Rift Valley views.",
      "image": "assets/images/mount_longonot.jpeg",
      "lat": -0.9115,
      "lng": 36.4555,
      "difficulty": "Medium",
      "duration": "4–5 hours",
      "nearby": ["Naivasha Town", "Campsites at Park Gate"],
      "food": ["Naivasha eateries", "Park kiosk (limited)"],
      "guides": "Available at the park entrance",
      "tags": ["day", "family"]
    },
    {
      "name": "Mount Kenya (Naro Moru Route)",
      "location": "Central Kenya",
      "description": "Alpine scenery, glaciers; summit Point Lenana if multi-day.",
      "image": "assets/images/Mt Kenya.jpeg",
      "lat": -0.1521,
      "lng": 37.3084,
      "difficulty": "Hard",
      "duration": "3–5 days",
      "nearby": ["Naro Moru Town", "Mountain huts"],
      "food": ["Lodges in Naro Moru", "Expedition rations"],
      "guides": "Certified guides & porters recommended",
      "tags": ["multi", "adventure"]
    },
    {
      "name": "Ngong Hills",
      "location": "Kajiado",
      "description": "Rolling hills with Rift Valley & city views.",
      "image": "assets/images/ngong hills.jpeg",
      "lat": -1.3439,
      "lng": 36.6500,
      "difficulty": "Easy",
      "duration": "3–4 hours",
      "nearby": ["Karen", "Ngong Town"],
      "food": ["Karen restaurants", "Ngong eateries"],
      "guides": "Optional; self-guided trails available",
      "tags": ["day", "family"]
    },
    {
      "name": "Hell's Gate National Park",
      "location": "Naivasha",
      "description": "Cliffs, gorges, geothermal features; hike & bike options.",
      "image": "assets/images/hell's gate.jpeg",
      "lat": -0.8845,
      "lng": 36.3659,
      "difficulty": "Medium",
      "duration": "Half-day to full-day",
      "nearby": ["Naivasha Lodges", "Elsamere"],
      "food": ["Naivasha restaurants"],
      "guides": "Guides available for gorge walks",
      "tags": ["day", "adventure"]
    },
    {
      "name": "Karura Forest",
      "location": "Nairobi",
      "description": "Waterfalls, caves, shaded forest trails.",
      "image": "assets/images/karura forest.jpg",
      "lat": -1.2441,
      "lng": 36.8280,
      "difficulty": "Easy",
      "duration": "1–3 hours",
      "nearby": ["Gigiri", "Muthaiga"],
      "food": ["Karura Café", "Nearby Nairobi eateries"],
      "guides": "Optional; maps available at gates",
      "tags": ["day", "family"]
    },
    {
      "name": "Loita Hills",
      "location": "Narok",
      "description": "Remote Maasai land, cultural trekking routes.",
      "image": "assets/images/loita hills.jpg",
      "lat": -1.6280,
      "lng": 35.7056,
      "difficulty": "Hard",
      "duration": "2–4 days",
      "nearby": ["Bush camps", "Maasai homestays"],
      "food": ["Camp meals", "Local homestays"],
      "guides": "Local Maasai guides essential",
      "tags": ["multi", "adventure"]
    },
    {
      "name": "Menengai Crater",
      "location": "Nakuru",
      "description": "One of the largest volcanic calderas with epic views.",
      "image": "assets/images/menengai-crater, Kenya.jpeg",
      "lat": -0.2167,
      "lng": 36.0833,
      "difficulty": "Medium",
      "duration": "3–4 hours",
      "nearby": ["Nakuru Town"],
      "food": ["Nakuru restaurants"],
      "guides": "Guides available at viewpoint",
      "tags": ["day"]
    },
  ];

  List<Map<String, dynamic>> get _filtered {
    final q = _searchCtrl.text.trim().toLowerCase();
    return hikes.where((h) {
      // search by name/location/highlight
      final matchesText = q.isEmpty ||
          h["name"].toString().toLowerCase().contains(q) ||
          h["location"].toString().toLowerCase().contains(q) ||
          h["description"].toString().toLowerCase().contains(q);

      // filter by tags
      final List<String> tags = List<String>.from(h["tags"] ?? []);
      final matchesFilters = _activeFilters.isEmpty ||
          _activeFilters.every((f) => tags.contains(f));

      return matchesText && matchesFilters;
    }).toList();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _toggleFilter(String tag) {
    setState(() {
      if (_activeFilters.contains(tag)) {
        _activeFilters.remove(tag);
      } else {
        _activeFilters.add(tag);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final chips = [
      _FilterChip(
        label: "Day Hikes",
        tag: "day",
        active: _activeFilters.contains("day"),
        onTap: _toggleFilter,
      ),
      _FilterChip(
        label: "Multi-Day Treks",
        tag: "multi",
        active: _activeFilters.contains("multi"),
        onTap: _toggleFilter,
      ),
      _FilterChip(
        label: "Family Friendly",
        tag: "family",
        active: _activeFilters.contains("family"),
        onTap: _toggleFilter,
      ),
      _FilterChip(
        label: "Adventure Level",
        tag: "adventure",
        active: _activeFilters.contains("adventure"),
        onTap: _toggleFilter,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Hiking")),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: "Search by name or location...",
                prefixIcon: const Icon(Icons.search),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // Filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(children: chips),
          ),

          // List
          Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text("No hikes match your filters"))
                : ListView.builder(
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) {
                      final hike = _filtered[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              hike["image"],
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                color: Colors.grey.shade200,
                                width: 60,
                                height: 60,
                                child: const Icon(Icons.image_not_supported),
                              ),
                            ),
                          ),
                          title: Text(hike["name"]),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("${hike["location"]} • ${hike["description"]}"),
                              const SizedBox(height: 4),
                              Text(
                                "Difficulty: ${hike["difficulty"]} • Duration: ${hike["duration"]}",
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                          isThreeLine: true,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => HikingDetailsPage(hike: hike),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final String tag;
  final bool active;
  final void Function(String tag) onTap;

  const _FilterChip({
    required this.label,
    required this.tag,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: ChoiceChip(
        label: Text(label),
        selected: active,
        onSelected: (_) => onTap(tag),
      ),
    );
  }
}
