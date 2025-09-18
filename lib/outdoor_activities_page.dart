import 'package:flutter/material.dart';
import 'package:smart_tour_guide/beach_page.dart';
import 'package:smart_tour_guide/hiking_page.dart';
import 'package:smart_tour_guide/outdoor_activities.dart';
import 'package:smart_tour_guide/safari_page.dart';

class OutdoorActivitiesPage extends StatelessWidget {
  const OutdoorActivitiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Outdoor Activities'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: ListView.builder(
        itemCount: 3,
        itemBuilder: (context, index) {
          final activity = outdoorActivities[index];
        return OutdoorCard(
          title: activity['title'] as String,
          imageUrl: activity['imageUrl'] as String,
          onTap: () {
            //Navigate based on index
              if (index == 0) {
                Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const BeachPage()));
              } else if (index == 1) {
                Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const SafariPage()));
              } else if (index == 2) {
                Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const HikingPage()));
              }
          },
        );
      }),
    );
  }
}

class OutdoorCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final VoidCallback onTap;
  const OutdoorCard({super.key,
  required this.title,
    required this.imageUrl,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(20),
          height: 220,                           // give it some height
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(
              image: AssetImage(imageUrl),    
              fit: BoxFit.cover,                 
            ),
          ),
          child: Stack( children: [                      
              // gradient so white text stays readable
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent,Colors.black,],
                    ),
                  ),
                ),
              ),
              // title text at bottom‑left
              Positioned(left: 16,bottom: 16,
                child: Text(title,style: const TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
      ),
    );
  }
}