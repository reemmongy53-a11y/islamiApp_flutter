import 'package:flutter/material.dart';
import 'package:islami_app/core/AppColor.dart';
import 'package:islami_app/core/AppImage.dart';
import 'package:islami_app/ui/Screen/Home/hadith/headith.dart';

class HeadithCarouselView extends StatelessWidget {
  Headith hadeth;

  HeadithCarouselView(this.hadeth, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 48, horizontal: 12),

      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        image: DecorationImage(
          image: AssetImage(AppImage.HeadithItem_background),
        ),
      ),

      child: Column(
        children: [
          Text(
            hadeth.title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: AppColor.Black),
          ),
          SizedBox(height: 24),
          Expanded(
            child: SingleChildScrollView(
              child: Text(
                hadeth.content,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: AppColor.Black),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
