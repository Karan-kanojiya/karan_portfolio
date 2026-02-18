
import 'package:flutter/material.dart';

import '../../../../project/local/db.dart';



class VideosMobileWidget extends StatefulWidget {
  const VideosMobileWidget({super.key});

  @override
  State<VideosMobileWidget> createState() => _VideosMobileWidgetState();
}

class _VideosMobileWidgetState extends State<VideosMobileWidget> {

  final List<Map<String, String>> projects = [
    {
      "image":
      "assets/images/Ccc.png",
      "title": "Cloud Call Center",
      "description":
      "Complete call center solution built using Flutter and APIs."
    },
    {
      "image":
      "assets/images/go2.png",
      "title": "Go2Dialer App",
      "description":
      "Cloud dialer app with CRM integration and real time calling."
    },

    {
      "image": "assets/images/todo.jpg",
      "title": "TODO",
      "description":
      "Fully functional ToDo app developed using Flutter with CRUD operations and modern UI design."
    },
    {
      "image": "assets/images/image.png ",
      "title": "Google Map Tracking",
      "description":
      "Google Maps tracking app built with Flutter featuring real-time location tracking, markers, and dynamic route updates using polylines."
    },
    {
      "image": "assets/images/wheather.jpg",
      "title": "Weather App",
      "description":
      "Weather app using Flutter and REST API showing real-time temperature, location-based weather, and dynamic UI updates.",
    },
    {
      "image": "assets/images/cal.png",
      "title": "Calculator App ",
      "description":
      "Beautiful calculator app built using Flutter with full arithmetic operations, responsive UI, and clean architecture."
    },



  ];


  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            'My Projects',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          /// ✅ Show Cards
          Wrap(
            children: List.generate(
              projects.length,
                  (index) {
                return projectCard(
                  projects[index]["image"]!,
                  projects[index]["title"]!,
                  projects[index]["description"]!,
                );
              },
            ),
          ),

        ],
      ),
    );
  }

  /// ✅ Project Card UI
  Widget projectCard(
      String image,
      String title,
      String description,
      ) {
    return Card(
      elevation: 6,
      margin: const EdgeInsets.all(10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Container(
        width: 300,
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                image,
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              description,
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 10),



          ],
        ),
      ),
    );
  }
}
