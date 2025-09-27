import 'package:flutter/material.dart';
import 'package:islami_app/core/Theme.dart';
import 'package:islami_app/core/cache/SharedPref.dart';
import 'package:islami_app/ui/Screen/Home/HomeScreen.dart';
import 'package:islami_app/ui/Screen/SplashScreen/SplashScreen.dart';
import 'package:islami_app/ui/Screen/intro/intro.dart';
import 'package:islami_app/ui/common/MostRecentProvider.dart';
import 'package:islami_app/ui/routes.dart';

import 'ui/ChapterDetails/ChapterDetails.dart';
import 'ui/Screen/Home/bearish/bearishContant.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MostRecentProvider.init();
  await SharedPref.init();
  // SharedPref.removeData(CachKeys.isFirstTime);
  bool? isFirstTime = SharedPref.getBooleen(CachKeys.isFirstTime);
  runApp(MyApp(isFirst: isFirstTime ?? true));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.isFirst});

  final bool isFirst;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      darkTheme: AppThemes.darkTheme,
      themeMode: ThemeMode.dark,
      routes: {
        AppRoutes.SplashScreen.routeName: (context) => SplashScreen(),
        AppRoutes.introScreen.routeName: (context) => Intro(),
        AppRoutes.HomeScreen.routeName: (context) => HomeScreen(),
        AppRoutes.Bearishcontant.routeName: (context) => Bearishcontant(),
        AppRoutes.Chapterdetails.routeName: (context) => Chapterdetails(),
      },
      initialRoute: isFirst
          ? AppRoutes.introScreen.routeName
          : AppRoutes.HomeScreen.routeName,
    );
  }
}
