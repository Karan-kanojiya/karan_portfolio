import 'package:flutter/material.dart';
import 'package:karan_portfolio/project/di/app_dependency_injection.dart';

import 'core/config/environment.dart';
import 'design/utils/app_theme.dart';
import 'features/home/home_page.dart';

/*void main() {
  runApp(const MyApp());
}*/

void main() async {
  runApp(const MyApp());
  WidgetsFlutterBinding.ensureInitialized();
  Environment.initialize(flavour: Flavour.production);
//  AppDependencyInjection.initDiServices();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.darkTheme,
      title: 'Karan Kanojiya 👋 | Flutter Developer',
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}