import 'package:flutter/material.dart';

class SpendingCategory {
  const SpendingCategory({
    required this.name,
    required this.icon,
    required this.percentage,
    required this.color,
    required this.softColor,
  });

  final String name;
  final IconData icon;
  final int percentage;
  final Color color;
  final Color softColor;
}
