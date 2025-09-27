import 'package:flutter/material.dart';
import 'package:islami_app/core/AppImage.dart';
import 'package:islami_app/core/data_tsapih.dart';
import 'dart:math' as math;

class Bearishcontant extends StatefulWidget {
  static const String routeName = 'bearish';

  const Bearishcontant({super.key});

  @override
  State<Bearishcontant> createState() => _BearishcontantState();
}

class _BearishcontantState extends State<Bearishcontant> {
  int currentIndex = 0;

  void onTasbihPress() {
    bool next = Taspih.items[currentIndex].onPress();
    setState(() {
      if (next) {
        currentIndex = (currentIndex + 1) % Taspih.items.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentItem = Taspih.items[currentIndex];

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: GestureDetector(
            onTap: onTasbihPress,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text("سَبِّحِ اسْمَ رَبِّكَ الأعلى "),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Column(
                      children: [
                        Image.asset(
                          AppImage.bearish_2,
                          width: 175,
                          height: 86,
                          fit: BoxFit.contain,
                        ),
                        Transform.rotate(
                          angle: 45 * math.pi / 100,
                          child: Image.asset(
                            AppImage.Sebha,
                            width: 379,
                            height: 381,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 70),
                        Container(
                          width: 300,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              currentItem.text,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontSize: 30,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        Text(
                          "${currentItem.counter}",
                          style: const TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: [
                              Shadow(color: Colors.black, blurRadius: 5),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
