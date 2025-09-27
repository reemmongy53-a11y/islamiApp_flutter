import 'package:flutter/material.dart';
import 'package:islami_app/core/AppColor.dart';
import 'package:islami_app/core/AppImage.dart';
import 'package:islami_app/core/ChapterDataClass.dart';
import 'package:islami_app/ui/common/MostRecentProvider.dart';

class MostResentSlider extends StatefulWidget {
  MostResentSlider({super.key});

  @override
  State<MostResentSlider> createState() => _MostResentSliderState();
}

class _MostResentSliderState extends State<MostResentSlider> {
  List<Chapter> visitedChapters = [];

  @override
  void initState() {
    super.initState();
    var savedChaptersIndeciesList = MostRecentProvider.getInstant()
        .grtMostRecentChapter();

    savedChaptersIndeciesList.forEach((chapterIndex) {
      var chapter = Chapter.chapters[chapterIndex - 1];
      visitedChapters.add(chapter);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Most Recently ", style: Theme.of(context).textTheme.titleSmall),
        SizedBox(height: 5),
        Container(
          height: 150,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Theme.of(context).colorScheme.primary,
                ),
                height: 150,
                width: MediaQuery.of(context).size.width * .7,
                child: Stack(
                  children: [
                    Row(
                      children: [
                        Expanded(child: Container()),
                        Expanded(
                          child: Image.asset(
                            AppImage.mostRecent,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          visitedChapters[index].englishName,
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(color: AppColor.White),
                        ),
                        Text(
                          visitedChapters[index].arabicName,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          visitedChapters[index].versesNumber,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) => SizedBox(width: 24),
            itemCount: visitedChapters.length,
          ),
        ),
      ],
    );
  }
}
