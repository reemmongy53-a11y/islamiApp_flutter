import 'package:flutter/material.dart';
import 'package:islami_app/core/AppColor.dart';
import 'package:islami_app/core/AppImage.dart';
import 'package:islami_app/core/DataClass.dart';
import 'package:islami_app/core/cache/SharedPref.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../routes.dart';

class Intro extends StatefulWidget {
  const Intro({super.key});

  static const String routeName = 'intro';

  @override
  State<Intro> createState() => _IntroState();
}

class _IntroState extends State<Intro> {
  PageController Control = PageController();
  int currentPage = 0;

  @override
  void initState() {
    Control = PageController(initialPage: 0);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.Black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 40),
          Image.asset(AppImage.mosque, width: 200),
          Image.asset(AppImage.islami, width: 150),

          const SizedBox(height: 40),

          Expanded(
            child: PageView.builder(
              controller: Control,
              itemCount: islami.Islami.length,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      islami.Islami[index].image,
                      width: 300,
                      height: 250,
                    ),
                    const SizedBox(height: 30),
                    Text(
                      islami.Islami[index].Text1,
                      style: TextStyle(color: AppColor.Gold, fontSize: 24),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      islami.Islami[index].Text2,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColor.Gold, fontSize: 18),
                    ),
                  ],
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                currentPage > 0
                    ? TextButton(
                        onPressed: () {
                          if (currentPage > 0) {
                            Control.previousPage(
                              duration: Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                        child: Text(
                          "Back",
                          style: TextStyle(color: AppColor.Gold, fontSize: 16),
                        ),
                      )
                    : SizedBox(),
                SmoothPageIndicator(
                  controller: Control,
                  count: islami.Islami.length,
                  effect: ExpandingDotsEffect(
                    activeDotColor: AppColor.Gold,
                    dotColor: AppColor.Gray,
                    dotHeight: 8,
                    dotWidth: 8,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    if (currentPage < islami.Islami.length - 1) {
                      Control.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      print("finish intro");
                      SharedPref.saveBooleen(CachKeys.isFirstTime, false);
                      Navigator.pushReplacementNamed(
                        context,
                        AppRoutes.HomeScreen.routeName,
                      );
                    }
                  },
                  child: Text(
                    currentPage == islami.Islami.length - 1 ? "Finish" : "Next",
                    style: TextStyle(color: AppColor.Gold, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
