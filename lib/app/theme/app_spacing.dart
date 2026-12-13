import 'package:flutter/material.dart';
import 'app_colors.dart';

abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;

  static const EdgeInsets screenPadding = EdgeInsets.symmetric(
    horizontal: lg,
    vertical: md,
  );

  static const EdgeInsets cardPadding = EdgeInsets.all(lg);

  static const double radiusSm = 10;
  static const double radiusMd = 14;
  static const double radiusLg = 20;
  static const double radiusSheet = 28;
  static const double radiusPill = 999;

  static const double minTapTarget = 44;

  static const List<BoxShadow> floatingShadow = [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 16,
      offset: Offset(0, 6),
    ),
  ];

  static List<Shadow> boldIconStroke(Color color, {double offset = 0.3}) => [
        Shadow(color: color, offset: Offset(offset, 0)),
        Shadow(color: color, offset: Offset(-offset, 0)),
        Shadow(color: color, offset: Offset(0, offset)),
        Shadow(color: color, offset: Offset(0, -offset)),
      ];
}
