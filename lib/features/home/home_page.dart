
import 'package:flutter/material.dart';

import '../contact_us/ui/contact_us_widget.dart';
import '../highlights/ui/highlights_widget.dart';
import '../intro/ui/intro_widget.dart';
import '../navbar/navbar_widget.dart';
import '../techstack/ui/techstack_widget.dart';
import '../videos/ui/videos_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
        //  NavBarWidget(),
          Expanded(
              child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                children: [
                  IntroWidget(),
                  HighlightsWidget(),
                  TechStackWidget(),
                  VideosWidget(),
                  ContactUsWidget()
                ],
              ),
            ),
          ))
        ],
      ),
    );
  }
}
