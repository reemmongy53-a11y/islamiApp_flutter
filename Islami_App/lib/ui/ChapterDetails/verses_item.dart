import 'package:flutter/material.dart';

class VersesItem extends StatelessWidget {
  String verse;
  int index;

  VersesItem(this.verse, this.index, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      alignment: Alignment.center,
      child: Text(
        "$verse {${index}}",
        style: Theme.of(context).textTheme.bodyLarge,
        textAlign: TextAlign.center,
        textDirection: TextDirection.rtl,
      ),
    );
  }
}
