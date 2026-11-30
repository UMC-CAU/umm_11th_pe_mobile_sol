import 'package:flutter/material.dart';

import '../app_colors.dart';

abstract final class AppTextStyles {
  static const titleLarge = TextStyle(
    fontFamily: 'Manrope',
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: AppColors.statisticValue,
  );

  static const titleMedium = TextStyle(
    fontFamily: 'Manrope',
    fontSize: 18,
    height: 1.4,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const bodyMedium = TextStyle(
    fontFamily: 'Manrope',
    fontSize: 16,
    height: 1.5,
    color: AppColors.textSecondary,
  );

  static const bodySmall = TextStyle(
    fontFamily: 'Manrope',
    fontSize: 14,
    height: 1.5,
    color: AppColors.textSecondary,
  );
}
