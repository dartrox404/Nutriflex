import 'package:flutter/material.dart';

extension AppExtension on BuildContext {
  ColorScheme get appcolors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  double get width => MediaQuery.of(this).size.width;
  double get height => MediaQuery.of(this).size.height;
}
