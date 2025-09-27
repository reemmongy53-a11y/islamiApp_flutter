import 'package:flutter/cupertino.dart';
import 'package:islami_app/core/AppImage.dart';
import 'package:islami_app/ui/Screen/Home/bearish/bearishContant.dart';
import 'package:islami_app/ui/Screen/Home/hadith/headithContant.dart';
import 'package:islami_app/ui/Screen/Home/quran/quranContant.dart';
import 'package:islami_app/ui/Screen/Home/radio/radioContant.dart';
import 'package:islami_app/ui/Screen/Home/time/timeContant.dart';

class islami {
  String image;
  String Text1;
  String Text2;
  Widget Taps;

  islami(this.image, this.Text1, this.Text2, this.Taps);

  static List<islami> Islami = [
    islami(AppImage.welcomeApp, "Welcome To Islmi App", "", Qurancontant()),
    islami(
      AppImage.welcomeToIslami,
      "Welcome To Islami",
      "We Are Very Excited To Have You In Our Community",
      HeadithContant(),
    ),
    islami(
      AppImage.quran,
      "Reading the Quran",
      "Read, and your Lord is the Most Generous",
      Bearishcontant(),
    ),
    islami(
      AppImage.bearish,
      "Bearish",
      "Praise the name of your Lord, the Most High",
      Radiocontant(),
    ),
    islami(
      AppImage.quranRadio,
      "Holy Quran Radio",
      "You can listen to the Holy Quran Radio through the application for free and easily",
      Timecontant(),
    ),
  ];
}
