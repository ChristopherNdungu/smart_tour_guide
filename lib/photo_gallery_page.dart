import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:smart_tour_guide/app_scaffold.dart';

class PhotoGalleryPage extends StatelessWidget {
  final List<String> images = [
    "assets/images/kenya_1.jpeg",
    "assets/images/kenya_2.jpeg",
    "assets/images/kenya_3.jpeg",
    "assets/images/kenya_4.jpeg",
    "assets/images/kenya_5.jpeg",
    "assets/images/kenya_6.jpg",
    "assets/images/kenya_7.jpg",
    "assets/images/kenya_8.jpg",
    "assets/images/kenya_9.jpg",
    "assets/images/kenya_10.jpg",
    "assets/images/kenya_11.jpg",
    "assets/images/kenya_12.jpg",
    "assets/images/kenya_8.jpg",
    "assets/images/Carnivore-Restaurant-Nairobi-1440x720.jpg",
    "assets/images/local-events2.jpg",
    "assets/images/nearby-places2.jpg",
    "assets/images/shopping2.jpg",
    "assets/images/sites & landmarks2.jpg",
    "assets/images/wildlife2.jpg",
    "assets/images/shopping3.jpg",
    "assets/images/sites & landmarks3.jpg",
    "assets/images/hiking.jpg",
    "assets/images/diani_beach2.jpeg",
    "assets/images/amboseli.jpg",
    "assets/images/bolt.jpeg",
    "assets/images/bus.jpeg",
    "assets/images/bus2.jpeg",
    "assets/images/canivore restaurant.jpeg",
    "assets/images/car rental.jpg",
    "assets/images/cultural festival - maasai mara.jpeg",
    "assets/images/diani_beach.jpeg",
    "assets/images/diani_beach2.jpeg",
    "assets/images/flights.jpeg",
    "assets/images/flights2.jpg",
    "assets/images/Fort Jesus_.jpeg",
    "assets/images/galleria mall.jpeg",
    "assets/images/hell's gate.jpeg",
    "assets/images/k1 klub house.jpg",
    "assets/images/karen blixen meuseum.jpeg",
    "assets/images/karura forest.jpg",
    "assets/images/lake Naivasha boat race.jpeg",
    "assets/images/lake_nakuru_park.jpeg",
    "assets/images/lamu_beach.jpg",
    "assets/images/local-events2.jpg",
    "assets/images/loita hills.jpg",
    "assets/images/maasai market.jpg",
    "assets/images/maasai_mara.jpg",
    "assets/images/mall.jpg",
    "assets/images/menengai-crater, Kenya.jpeg",
    "assets/images/mount_longonot.jpeg",
    "assets/images/Mt Kenya.jpeg",
    "assets/images/nairobi food and music festival.jpeg",
    "assets/images/ngong hills.jpeg",
    "assets/images/nyali.jpg",
    "assets/images/Ol Pejeta Conservancy.jpeg",
    "assets/images/rift valley view point.jpg",
    "assets/images/samburu.jpeg",
    "assets/images/sgr.jpeg",
    "assets/images/talisman restaurant.jpg",
    "assets/images/tiwi_beach.jpg",
    "assets/images/tsavo.jpeg",
    "assets/images/two rivers mall.jpeg",
    "assets/images/uber.jpg",
    "assets/images/uhuru gardens.jpeg",
    "assets/images/village market.jpg",
    "assets/images/watamu_beach.jpeg",
    
  ];
  PhotoGalleryPage({super.key});

  @override
  Widget build(BuildContext context) {

    // Get screen width
    double screenWidth = MediaQuery.of(context).size.width;

    // Decide number of columns based on width
    int crossAxisCount = 2; // phones
    if (screenWidth >= 1200) {
      crossAxisCount = 4; // desktop
    } else if (screenWidth >= 800) {
      crossAxisCount = 3; // tablets
    }

    return AppScaffold(
      title: 'Photo Gallery',
      
      
      body: Padding(
        padding:  EdgeInsets.all(8.0),
        child: MasonryGridView.count(
          crossAxisCount: crossAxisCount, // 2 columns
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          itemCount: images.length,
          itemBuilder: (context, index) {
            return SizedBox(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  images[index],
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}