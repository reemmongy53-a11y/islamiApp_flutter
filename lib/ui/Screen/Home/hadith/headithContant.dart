import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/ui/Screen/Home/hadith/headith.dart';
import 'package:islami_app/ui/Screen/Home/hadith/headithCarouselView.dart';

class HeadithContant extends StatefulWidget {
  const HeadithContant({super.key});

  @override
  State<HeadithContant> createState() => _HeadithContantState();
}

class _HeadithContantState extends State<HeadithContant> {
  final CarouselController controller = CarouselController(initialItem: 0);

  @override
  Widget build(BuildContext context) {
    if (allHadeth.isEmpty) {
      loadHedethFile();
    }
    return Container(
      child: allHadeth.isEmpty
          ? Center(child: CircularProgressIndicator())
          : CarouselView.weighted(
              controller: controller,
              itemSnapping: true,
              flexWeights: const <int>[1, 8, 1],
              children: allHadeth.map((hadeth) {
                return HeadithCarouselView(hadeth);
              }).toList(),
            ),
    );
  }

  List<Headith> allHadeth = [];

  void loadHedethFile() async {
    String fileContent = await rootBundle.loadString(
      "assets/headith/merged.txt",
    );
    List<String> hadethContentList = fileContent.trim().split("#");
    for (int i = 0; i < hadethContentList.length; i++) {
      String singleHadethContent = hadethContentList[i].trim();
      int indexOfirstLine = singleHadethContent.indexOf("\n");
      String title = singleHadethContent.substring(0, indexOfirstLine);
      String content = singleHadethContent.substring(indexOfirstLine + 1);
      Headith hadeth = Headith(title, content);
      allHadeth.add(hadeth);
    }
    setState(() {});
  }
}
