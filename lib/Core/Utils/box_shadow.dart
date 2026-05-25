import 'package:flutter/material.dart';

abstract class AppBoxShadows {
  static List<BoxShadow> mainShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.05),
      blurRadius: 10,
      offset: const Offset(0, 5),
    ),
  ];
}
