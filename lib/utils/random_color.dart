import 'dart:ui';

import 'app_colors.dart';

Color getRandomColorForIndex(int index, List<Color> colors) {
  // Fallback color if the list is empty
  if (colors.isEmpty) {
    return AppColors.grey; // Default fallback color
  }

  // Handle negative indices and ensure within bounds
  final adjustedIndex = (index % colors.length + colors.length) % colors.length;

  return colors[adjustedIndex];
}
