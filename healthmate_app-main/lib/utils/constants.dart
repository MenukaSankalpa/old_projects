import 'package:flutter/material.dart';

/// App Colors
class AppColors {
  static const primary = Color(0xFF2F63E8);       // Blue for main UI
  static const primaryLight = Color(0xFF3D79F7);  // Light Blue variant
  static const success = Color(0xFF28A745);       // Green for success
  static const error = Color(0xFFDC3545);         // Red for errors
  static const warning = Color(0xFFFFC107);       // Yellow for warnings
  static const steps = Color(0xFF4CAF50);         // Steps = Green
  static const calories = Color(0xFFF44336);      // Calories = Red
  static const water = Color(0xFF2196F3);         // Water = Blue
  static const background = Color(0xFFF5F9FA);    // Page background
  static const cardBackground = Color(0xFFFFFFFF); // Card white
}

/// App Text Styles
class AppTextStyles {
  static const heading = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
  );

  static const subheading = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.black87,
  );

  static const body = TextStyle(
    fontSize: 14,
    color: Colors.black87,
  );

  static const label = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: Colors.black54,
  );
}

/// Common Paddings
class AppPadding {
  static const screen = EdgeInsets.all(16);
  static const card = EdgeInsets.symmetric(horizontal: 16, vertical: 12);
  static const field = EdgeInsets.symmetric(horizontal: 16, vertical: 8);
}

/// Common Radius
class AppRadius {
  static const card = 16.0;
  static const button = 12.0;
}

/// Common Sizes
class AppSizes {
  static const icon = 28.0;
  static const avatar = 40.0;
  static const spacing = 16.0;
}
