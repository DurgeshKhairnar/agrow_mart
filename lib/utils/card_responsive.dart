import 'package:flutter/material.dart';

class ResponsiveGridConfig {
  final BuildContext context;

  ResponsiveGridConfig(this.context);

  bool get isMobile => MediaQuery.of(context).size.width < 600;
  bool get isTablet => MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width < 1024;
  bool get isDesktop => MediaQuery.of(context).size.width >= 1024;

  // Cross Axis Count Logic
  int get crossAxisCount {
    if (isMobile) return 2;
    if (isTablet) return 3;
    if (isDesktop) return 5;
    return 2;
  }

  // Aspect Ratio Logic (Card chi height manage karnyathi)
  double get aspectRatio {
    if (isMobile) return 0.76; // Mobile sathi thoda ulat (portrait)
    if (isTablet) return 0.85; 
    if (isDesktop) return 0.90; // Desktop var cards broad distat
    return 0.75;
  }
}