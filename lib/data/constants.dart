import 'package:flutter/material.dart';

class KConstants {
  static const String themeModeKey = 'themeModeKey';
}

class KTextStyle {
  static const TextStyle titleTealTex = TextStyle(
    color: Colors.teal,
    fontSize: 18.0,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle description = TextStyle(fontSize: 16.0);

  KTextStyle(String elementAt);
}

class KValue {
  static const keyConcepts = 'Key Concepts';
  static const cleanUi = 'Clean UI';
  static const fixbugs = 'Fix Bugs';
  static const basicLayout = 'Basic Layout';
}
