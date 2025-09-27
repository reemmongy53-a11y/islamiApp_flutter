import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_app/core/AppColor.dart';
import 'package:islami_app/core/AppImage.dart';
import 'package:islami_app/core/DataClass.dart';
import 'package:islami_app/core/icons.dart';
import 'package:islami_app/ui/common/costomScaffold.dart';

class Homescreen extends StatefulWidget {
  static const String routeName = 'home';

  Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int selectedTapIndex = 0;

  final List<String> backgrounds = [
    AppImage.background,
    AppImage.hadith,
    AppImage.bearish2,
    AppImage.radio,
    AppImage.time,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppScreenWrapper(
        background: backgrounds[selectedTapIndex],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 5),
            Stack(
              children: [
                Image.asset(
                  AppImage.mosque,
                  width: 291,
                  height: 151,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 70,
                  left: 70,
                  child: Image.asset(
                    AppImage.islami,
                    width: 164.86,
                    height: 72.42,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
            Expanded(
              flex: 1,
              child: Container(width: double.infinity, height: double.infinity),
            ),
            Expanded(
              flex: 9,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: islami.Islami[selectedTapIndex].Taps,
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedTapIndex,
        onTap: (index) {
          setState(() {
            selectedTapIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            backgroundColor: AppColor.Gold,
            icon: SvgPicture.asset(AppIcons.quran, width: 24, height: 24),
            label: "Quran",
          ),
          BottomNavigationBarItem(
            backgroundColor: AppColor.Gold,
            icon: SvgPicture.asset(AppIcons.hadith, width: 24, height: 24),
            label: "Hadith",
          ),
          BottomNavigationBarItem(
            backgroundColor: AppColor.Gold,
            icon: SvgPicture.asset(AppIcons.bearish, width: 24, height: 24),
            label: "Bearish",
          ),
          BottomNavigationBarItem(
            backgroundColor: AppColor.Gold,
            icon: SvgPicture.asset(AppIcons.radio, width: 24, height: 24),
            label: "Radio",
          ),
          BottomNavigationBarItem(
            backgroundColor: AppColor.Gold,
            icon: SvgPicture.asset(AppIcons.time, width: 24, height: 24),
            label: "Time",
          ),
        ],
      ),
    );
  }
}
