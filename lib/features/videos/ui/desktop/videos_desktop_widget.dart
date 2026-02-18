import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../design/utils/app_colors.dart';
import '../../../../project/di/app_dependency_injection.dart';
import '../../bloc/videos_bloc.dart';

/*
class VideosDesktopWidget extends StatefulWidget {
  const VideosDesktopWidget({super.key});

  @override
  State<VideosDesktopWidget> createState() => _VideosDesktopWidgetState();
}

class _VideosDesktopWidgetState extends State<VideosDesktopWidget> {
  final VideosBloc videosBloc = AppDependencyInjection.getIt.get();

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



  ];

  @override
  void initState() {
    videosBloc.add(VideosFetchEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: const EdgeInsets.only(bottom: 40),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text(
            'My Projects',
            style: TextStyle(fontSize: 40),
          ),
          const SizedBox(height: 40),
          BlocConsumer<VideosBloc, VideosState>(
            bloc: videosBloc,
            listener: (context, state) {},
            buildWhen: (previous, current) => current is! VideosActionState,
            listenWhen: (previous, current) => current is VideosActionState,
            builder: (context, state) {
              switch (state.runtimeType) {
                case VideosFetchedState:
                  final successState = state as VideosFetchedState;

                  return Wrap(
                      direction: Axis.horizontal,
                      children:
                          List.generate(successState.videos.length, (index) {
                        return videoContainer(
                            successState.videos[index].thumbnailUrl,
                            successState.videos[index].title,
                            successState.videos[index].videoId);
                      }));
                default:
                  return Center(
                    child: CircularProgressIndicator(
                      color: AppColors.purple,
                    ),
                  );
              }
            },
          )
        ]));
  }

  Widget videoContainer(String imageUrl, String title, String videoId) {
    return InkWell(
      onTap: () {
        launchUrl(Uri.parse('https://youtu.be/$videoId'));
      },
      child: Container(
        margin: const EdgeInsets.all(8),
        width: 338,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              width: 338,
              height: 190,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                      image: NetworkImage(imageUrl), fit: BoxFit.cover)),
            ),
            Text(title)
          ],
        ),
      ),
    );
  }
}
*/
import 'package:flutter/material.dart';

class VideosDesktopWidget extends StatefulWidget {
  const VideosDesktopWidget({super.key});

  @override
  State<VideosDesktopWidget> createState() => _VideosDesktopWidgetState();
}

class _VideosDesktopWidgetState extends State<VideosDesktopWidget> {

  /// ✅ Your Projects List
  final List<Map<String, String>> projects = [

    {
      "image": "assets/images/Ccc.png",
      "title": "Cloud Call Center",
      "description":
      "Complete call center solution built using Flutter and APIs."
    },

    {
      "image": "assets/images/go2.png",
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
      "image": "assets/images/image.png",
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

      margin: const EdgeInsets.only(bottom: 40, left: 40, right: 40),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          /// TITLE
          const Text(
            'My Projects',
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 40),

          /// PROJECT CARDS
          Wrap(

            spacing: 20,
            runSpacing: 20,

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


  Widget projectCard(
      String image,
      String title,
      String description,
      ) {

    return Container(

      width: 338,

      margin: const EdgeInsets.all(8),

      child: Card(

        elevation: 8,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),

        child: Padding(

          padding: const EdgeInsets.all(12),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              /// IMAGE
              ClipRRect(

                borderRadius: BorderRadius.circular(8),

                child: Image.asset(
                  image,
                  width: 338,
                  height: 190,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.error,
                      size: 100,
                      color: Colors.red,
                    );
                  },
                ),


              ),

              const SizedBox(height: 12),

              /// TITLE
              Text(

                title,

                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),

              ),

              const SizedBox(height: 6),

              /// DESCRIPTION
              Text(

                description,

                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  height: 1.4,
                ),

              ),

              const SizedBox(height: 12),




            ],

          ),

        ),

      ),

    );
  }

}
