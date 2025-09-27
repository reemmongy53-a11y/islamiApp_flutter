import 'dart:async';

import 'package:flutter/material.dart';
import 'package:islami_app/core/AppImage.dart';

import '../Home/HomeScreen.dart' as AppRoutes;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String routeName = "Splash";

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, AppRoutes.HomeScreen.routeName);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImage.sky),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  const SizedBox(width: 65),
                  Image.asset(
                    AppImage.mosque,
                    width: 270,
                    fit: BoxFit.fitWidth,
                  ),
                  Image.asset(AppImage.lantern, width: 75),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Image.asset(AppImage.shape1, width: 87),
                  ),
                  const SizedBox(width: 40),
                  Image.asset(AppImage.islameLogo, width: 173.72, height: 232),
                ],
              ),
              const Spacer(),
              Align(
                alignment: Alignment.centerRight,
                child: Image.asset(AppImage.shape2, width: 90),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Image.asset(AppImage.route, width: 244, height: 220),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
