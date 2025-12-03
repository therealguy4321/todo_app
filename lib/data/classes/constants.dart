import 'package:flutter/material.dart';

class KConstants {
  static const String themeModeKey = 'themeModeKey';
}

class KTextStyle {
  static const TextStyle headerStyle = TextStyle(
    color: Colors.greenAccent,
    fontSize: 24,
    fontWeight: FontWeight.bold,
    fontFamily: 'Serif',
  );

  static const TextStyle bodyStyle = TextStyle(
    fontSize: 16,
    fontFamily: 'Serif',
  );
}

class KValue {
  static const String basicLayout = 'Basic Layout';
  static const String cleanUi = 'Clean UI';
  static const String responsiveDesign = 'Responsive Design';
  static const String userFriendly = 'User Friendly';
}
