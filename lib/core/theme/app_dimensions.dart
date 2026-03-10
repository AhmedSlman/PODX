import 'package:flutter/material.dart';

// ==========================================================================
//  APP DIMENSIONS - Flat & Premium Metrics
// ==========================================================================

abstract class AppSpacing {
  static const double x2 = 2;
  static const double x4 = 4;
  static const double x8 = 8;
  static const double x12 = 12;
  static const double x16 = 16;
  static const double x20 = 20;
  static const double x24 = 24;
  static const double x32 = 32;

  static const double screenPadding = 24;
  static const double sectionGap = 24;
  static const double cardPadding = 16;

  static const EdgeInsets screenH = EdgeInsets.symmetric(
    horizontal: screenPadding,
  );
  static const EdgeInsets screenAll = EdgeInsets.all(screenPadding);
  static const EdgeInsets cardAll = EdgeInsets.all(cardPadding);

  static EdgeInsets symmetric({double h = 0, double v = 0}) =>
      EdgeInsets.symmetric(horizontal: h, vertical: v);
}

abstract class AppRadius {
  static const double r4 = 4;
  static const double r8 = 8;
  static const double r12 = 12;
  static const double r16 = 16;
  static const double r24 = 24;

  static final BorderRadius x4 = BorderRadius.circular(r4);
  static final BorderRadius x8 = BorderRadius.circular(r8);
  static final BorderRadius x12 = BorderRadius.circular(r12);
  static final BorderRadius x16 = BorderRadius.circular(r16);
  static final BorderRadius x24 = BorderRadius.circular(r24);

  static final BorderRadius sheetTop = BorderRadius.vertical(
    top: Radius.circular(r24),
  );

  static BorderRadius get cardAll => x16;
  static BorderRadius get buttonAll => x16; // Standard 16px radius for buttons
  static BorderRadius get inputAll => x16;
}

abstract class AppSizes {
  // Icons
  static const double icon16 = 16;
  static const double icon20 = 20;
  static const double icon24 = 24;
  static const double icon32 = 32;
  static const double icon48 = 48;

  // Buttons
  static const double button56 = 56; // Premium tall hit area
  static const double button44 = 44; // Secondary/Small buttons
  static const double buttonMinW120 = 120;

  // Avatar
  static const double avatar45 = 45;
  static const double avatar55 = 55;
  static const double avatar68 = 68;

  // Layout
  static const double appBar56 = 56;
  static const double statusBar44 = 44;
  static const double sheetMax450 = 450;

  // Lines
  static const double divider05 = 0.5;
  static const double border1 = 1;
  static const double border15 = 1.5;
}

abstract class AppShadows {
  // Premium apps strip out standard Material shadows. We use a barely-there shadow or none at all.
  static const BoxShadow none = BoxShadow(color: Colors.transparent);

  static const BoxShadow subtleCard = BoxShadow(
    color: Color(0x05000000), // 2% Black / Virtually invisible
    blurRadius: 10,
    offset: Offset(0, 2),
  );

  static const List<BoxShadow> card = [subtleCard];
  static const List<BoxShadow> elevated = [none];
  static const List<BoxShadow> sheet = [none];
}

abstract class AppDurations {
  static const Duration ms150 = Duration(milliseconds: 150);
  static const Duration ms300 = Duration(milliseconds: 300);
  static const Duration ms500 = Duration(milliseconds: 500);
}
