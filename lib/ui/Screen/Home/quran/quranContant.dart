import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:islami_app/core/AppColor.dart';
import 'package:islami_app/core/ChapterDataClass.dart';
import 'package:islami_app/core/icons.dart';
import 'package:islami_app/ui/Screen/Home/quran/MostResentSlider.dart';
import 'package:islami_app/ui/Screen/Home/quran/chapter_row.dart';
import 'package:islami_app/ui/common/MostRecentProvider.dart';

class Qurancontant extends StatefulWidget {
  Qurancontant({super.key}) {}

  @override
  State<Qurancontant> createState() => _QurancontantState();
}

class _QurancontantState extends State<Qurancontant> {
  final List<Chapter> chapters = Chapter.getQuranChapter();
  List<Chapter> filteredChapters = [];

  _QurancontantState() {
    filteredChapters = chapters;
  }

  @override
  Widget build(BuildContext context) {
    MostRecentProvider provider = MostRecentProvider.getInstant();
    return Column(
      children: [
        TextField(
          onChanged: (text) {
            filterChapter(text.toLowerCase());
          },
          decoration: InputDecoration(
            hintText: "Sura Name",
            prefixIcon: ImageIcon(
              Svg(AppIcons.quran),
              color: Theme.of(context).colorScheme.primary,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.primary,
                width: 1,
              ),
            ),
          ),
        ),
        SizedBox(height: 10),
        MostResentSlider(),
        SizedBox(height: 10),
        Expanded(
          child: ListView.separated(
            itemBuilder: (context, index) {
              return ChapterRow(chapter: filteredChapters[index]);
            },
            separatorBuilder: (context, index) {
              return Container(
                padding: EdgeInsets.symmetric(vertical: 18),
                height: 1,
                color: AppColor.White,
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 64),
              );
            },

            itemCount: filteredChapters.length,
          ),
        ),
      ],
    );
  }

  void filterChapter(String text) {
    List<Chapter> filterList = [];
    for (int i = 0; i < chapters.length; i++) {
      if (chapters[i].englishName.toLowerCase().contains(text) ||
          chapters[i].arabicName.toLowerCase().contains(text)) {
        filterList.add(chapters[i]);
      }
    }
    setState(() {
      filteredChapters = filterList;
    });
  }
}
