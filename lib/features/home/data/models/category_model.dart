import 'package:flutter/material.dart';

class CategoryModel {
  final Color accent;
  final IconData icon;
  final String title, route, subTitle;

  CategoryModel({
    required this.icon,
    required this.title,
    required this.route,
    required this.accent,
    required this.subTitle,
  });
}
