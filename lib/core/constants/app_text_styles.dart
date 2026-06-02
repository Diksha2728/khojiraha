import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const TextStyle headingLarge = TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.primary);
  static const TextStyle headingMedium = TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary);
  static const TextStyle headingSmall = TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textSecondary);
  static const TextStyle labelText = TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textSecondary);
  static const TextStyle buttonText = TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white);
  static const TextStyle bodyMedium = TextStyle(fontSize: 14, color: AppColors.textSecondary);
  static const TextStyle bodySmall = TextStyle(fontSize: 12, color: AppColors.textHint);
}