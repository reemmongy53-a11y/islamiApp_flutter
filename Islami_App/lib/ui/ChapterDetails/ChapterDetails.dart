import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/AppImage.dart';
import 'package:islami_app/core/ChapterDataClass.dart';
import 'package:islami_app/ui/ChapterDetails/verses_item.dart';
import 'package:islami_app/ui/common/MostRecentProvider.dart';

class Chapterdetails extends StatefulWidget {
  static const String routeName = 'details';

  Chapterdetails({super.key});

  @override
  State<Chapterdetails> createState() => _ChapterdetailsState();
}

class _ChapterdetailsState extends State<Chapterdetails> {
  List<String> verses = [];

  @override
  Widget build(BuildContext context) {
    var chapter = ModalRoute.of(context)!.settings.arguments as Chapter;
    saveChapterToListVisited(chapter);
    if (verses.isEmpty) loadVerses(chapter.chapterIndex);
    return Scaffold(
      appBar: AppBar(title: Text(chapter.englishName)),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(AppImage.leftCcorner),
              Text(
                chapter.arabicName,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Image.asset(AppImage.rightCorner),
            ],
          ),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                return VersesItem(verses[index], index + 1);
              },
              separatorBuilder: (context, index) => Container(
                height: 1,
                margin: EdgeInsets.symmetric(horizontal: 32),
                color: Theme.of(context).colorScheme.primary,
              ),
              itemCount: verses.length,
            ),
          ),
          Image.asset(AppImage.bottomDecoration),
        ],
      ),
    );
  }

  void saveChapterToListVisited(Chapter chapter) {
    MostRecentProvider.getInstant().saveChapter(chapter.chapterIndex);
  }

  void loadVerses(int chapterIndex) async {
    String contant = await rootBundle.loadString(
      "assets/files/$chapterIndex.txt",
    );
    List<String> lines = contant.trim().split("\n");
    setState(() {
      verses = lines;
    });
  }
}
