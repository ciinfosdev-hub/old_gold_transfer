import 'package:flutter/material.dart';

class ResponsiveUtils {
  ResponsiveUtils._();

  static bool isMobile(BuildContext context) {
    return MediaQuery.sizeOf(context).width < 600;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= 600 && width < 1024;
  }

  static bool isWeb(BuildContext context) {
    return MediaQuery.sizeOf(context).width >= 1024;
  }

  static Size getDesignSize(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    if (width >= 1024) {
      // Web/Desktop
      return const Size(1440, 900);
    }

    if (width >= 600) {
      // Tablet
      return const Size(768, 1024);
    }

    // Mobile
    return const Size(375, 812);
  }
}
