import 'package:flutter/material.dart';

class AppScreenWrapper extends StatelessWidget {
  final Widget child;
  final String background;

  const AppScreenWrapper({
    required this.child,
    required this.background,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(background),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.6),
                  Colors.black.withOpacity(0.9),
                ],
              ),
            ),
            child: child,
          ),
        ),
      ],
    );
  }
}
