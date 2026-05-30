// lib/constants/app_theme.dart
// AZHLY Brand Colors - Same as website (#141b4d navbar, #6d28d9 purple, brand-pink)

import 'package:flutter/material.dart';

class AppColors {
  // Primary Brand Colors (from website navbar & SmartRoomFinder)
  static const Color navyDark = Color(0xFF141B4D);       // Website navbar bg
  static const Color sidebarDark = Color(0xFF140D2E);    // SmartRoom sidebar bg
  static const Color sidebarActive = Color(0xFF2D1B69);  // Sidebar active item
  static const Color purple = Color(0xFF6D28D9);          // Primary purple
  static const Color purpleDark = Color(0xFF5B21B6);      // Dark purple hover
  static const Color purpleLight = Color(0xFF3B1FA3);     // Section titles
  static const Color brandPink = Color(0xFFEC4899);       // Website CTA pink

  // Status Colors
  static const Color occupied = Color(0xFFFCA5A5);        // Red-300
  static const Color free = Color(0xFFBBF7D0);            // Green-200
  static const Color makeup = Color(0xFFFDE68A);           // Yellow-200
  static const Color breakColor = Color(0xFFE5E7EB);      // Gray-200

  // Text & Background
  static const Color white = Colors.white;
  static const Color bgLight = Color(0xFFF9FAFB);         // App background
  static const Color cardBg = Colors.white;
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color border = Color(0xFFE5E7EB);

  // Task Type Colors
  static const Color makeupBg = Color(0xFFF3E8FF);
  static const Color makeupText = Color(0xFF7C3AED);
  static const Color labBg = Color(0xFFDBEAFE);
  static const Color labText = Color(0xFF1D4ED8);
  static const Color seminarBg = Color(0xFFFFEDD5);
  static const Color seminarText = Color(0xFFC2410C);
  static const Color extraBg = Color(0xFFDCFCE7);
  static const Color extraText = Color(0xFF15803D);
}

class AppTextStyles {
  static const TextStyle heading = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.purpleLight,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    color: AppColors.textSecondary,
  );

  static const TextStyle labelSmall = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );
}

class AppRadius {
  static const double card = 14.0;
  static const double button = 10.0;
  static const double chip = 20.0;
  static const double input = 10.0;
}

class AppShadow {
  static List<BoxShadow> card = [
    BoxShadow(
      color: Colors.black.withOpacity(0.06),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  static List<BoxShadow> elevated = [
    BoxShadow(
      color: AppColors.purple.withOpacity(0.18),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];
}