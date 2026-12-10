import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract final class AppSpacing {
  // Horizontal Spacing
  static double get xs => 4.w;
  static double get sm => 8.w;
  static double get md => 12.w;
  static double get lg => 16.w;
  static double get xl => 20.w;
  static double get xxl => 24.w;
  static double get xxxl => 32.w;

  // Vertical Spacing
  static double get verticalXs => 4.h;
  static double get verticalSm => 8.h;
  static double get verticalMd => 12.h;
  static double get verticalLg => 16.h;
  static double get verticalXl => 20.h;
  static double get verticalXxl => 24.h;
  static double get verticalXxxl => 32.h;

  // Border Radius
  static double get radiusSm => 8.r;
  static double get radiusMd => 12.r;
  static double get radiusLg => 16.r;
  static double get radiusXl => 20.r;
  static double get radiusXxl => 24.r;

  // Icon Sizes
  static double get iconSm => 16.r;
  static double get iconMd => 20.r;
  static double get iconLg => 24.r;
  static double get iconXl => 32.r;

  // Component Sizes
  static double get buttonHeight => 52.h;
  static double get inputHeight => 52.h;
  static double get appBarHeight => 56.h;
}
