import 'package:flutter/material.dart';
import 'package:harvest/ui/core/theme/colors.dart';

final ThemeData lightTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: HarvestColors.seedColor,
    brightness: Brightness.light,
  ),
  useMaterial3: true,
);

final ThemeData darkTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: HarvestColors.seedColor,
    brightness: Brightness.dark,
  ),
  useMaterial3: true,
);