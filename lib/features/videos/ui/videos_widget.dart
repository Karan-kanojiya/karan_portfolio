
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

import 'desktop/videos_desktop_widget.dart';
import 'mobile/videos_mobile_widget.dart';

class VideosWidget extends StatelessWidget {
  const VideosWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      desktop: (p0) => const VideosDesktopWidget(),
      mobile: (p0) => const VideosMobileWidget(),
      tablet: (p0) => const VideosDesktopWidget(),
    );
  }
}
