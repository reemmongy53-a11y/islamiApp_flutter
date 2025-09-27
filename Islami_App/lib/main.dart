import 'package:flutter/material.dart';
import 'package:islami_app/core/Theme.dart';
import 'package:islami_app/ui/Screen/SplashScreen/SplashScreen.dart';
import 'package:islami_app/ui/Screen/intro/intro.dart';
import 'package:islami_app/ui/common/MostRecentProvider.dart';
import 'package:islami_app/ui/routes.dart';

import 'ui/ChapterDetails/ChapterDetails.dart';
import 'ui/Screen/Home/bearish/bearishContant.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MostRecentProvider.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      darkTheme: AppThemes.darkTheme,
      themeMode: ThemeMode.dark,
      routes: {
        AppRoutes.introScreen.routeName: (context) => Intro(),
        AppRoutes.Homescreen.routeName: (context) => Homescreen(),
        AppRoutes.Chapterdetails.routeName: (context) => Chapterdetails(),
        AppRoutes.Bearishcontant.routeName: (context) => Bearishcontant(),
        AppRoutes.SplashScreen.routeName: (context) => SplashScreen(),
      },
      initialRoute: AppRoutes.SplashScreen.routeName,
    );
  }
}
