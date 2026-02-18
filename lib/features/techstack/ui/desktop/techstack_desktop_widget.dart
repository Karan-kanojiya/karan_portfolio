
import 'package:flutter/material.dart';

import '../../../../design/constants/app_constants.dart';
import '../../../../design/utils/app_colors.dart';
import '../../../../design/widgets/app_image_widget.dart';

class TechstackDesktopWidget extends StatelessWidget {
  const TechstackDesktopWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 50),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                  style: const TextStyle(
                      color: Colors.white, fontFamily: 'Preah', fontSize: 24),
                  children: [
                    const TextSpan(
                        text:
                            'I have strong expertise in modern'),
                    TextSpan(
                        text: ' Flutter Developer \n',
                        style: TextStyle(color: AppColors.purple)),
                    const TextSpan(
                        text:
                            'to build scalable and high-quality mobile applications.'),
                  ]),
            ),
            const SizedBox(height: 20),
            Container(
              // width: ,
              child: const Text(
                "I am a Flutter Developer with 3+ years of experience building scalable and high-performance mobile applications. Currently, I am working on live projects including Cloud Call Center and Go-To Dialer apps, where I handle UI development, API integration, Firebase, and state management. I am passionate about creating seamless user experiences and delivering production-ready applications.",
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            Column(
              children: [


                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(

                    techStackImages.length >= 3
                        ? 3
                        : techStackImages.length,

                        (index) => techStackCircle(
                      techStackImages.values.toList()[index],
                    ),

                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(

                    techStackImages.length > 3
                        ? techStackImages.length - 3
                        : 0,

                        (index) => techStackCircle(

                      techStackImages.values
                          .toList()[index + 3],

                    ),

                  ),
                ),

              ],
            )

          ],
        ),
      ),
    );
  }

  Widget techStackCircle(String imagePath) {
    return Container(
      margin: const EdgeInsets.all(6),
      height: 54,
      width: 54,
      padding: const EdgeInsets.all(8),
      decoration:
          BoxDecoration(shape: BoxShape.circle, color: AppColors.violet),
      child: AppImageWidget(
        path: imagePath,
      ),
    );
  }
}
