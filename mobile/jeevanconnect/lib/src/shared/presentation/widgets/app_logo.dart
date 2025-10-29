import 'package:flutter/material.dart';

import '../../../config/data/assets.dart';

class AppLogo extends StatelessWidget {
  final double height;
  final String color;

  const AppLogo({super.key, required this.height, this.color = "blue"});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Hero(
        tag: "AerobiosysLogo",
        child: Image.asset(
          color == "blue" ? AppAssets.logoBlue : AppAssets.logoWhite,
          fit: BoxFit.fitHeight,
        ),
      ),
    );
  }
}
