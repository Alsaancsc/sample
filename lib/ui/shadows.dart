import 'package:flutter/material.dart';

/// Preset shadows to mimic playful, soft UI from the mock.
class AppShadows {
  AppShadows._();

  /// Big offset stack shadow like card blocks
  static List<BoxShadow> bigCard = const [
    BoxShadow(
      color: Color(0x33000000),
      blurRadius: 0,
      spreadRadius: 0,
      offset: Offset(4, 6),
    ),
  ];

  /// Small pill button shadow
  static List<BoxShadow> pill = const [
    BoxShadow(
      color: Color(0x33000000),
      blurRadius: 0,
      spreadRadius: 0,
      offset: Offset(3, 4),
    ),
  ];

  /// Inner container shadow seen on inset-like chips
  static List<BoxShadow> smallCard = const [
    BoxShadow(
      color: Color(0x22000000),
      blurRadius: 0,
      spreadRadius: 0,
      offset: Offset(3, 4),
    ),
  ];
}

BorderRadius borderRadiusLarge() => BorderRadius.circular(16);
BorderRadius borderRadiusMedium() => BorderRadius.circular(12);
BorderRadius borderRadiusPill() => BorderRadius.circular(24);
