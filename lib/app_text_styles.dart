import 'package:flutter/cupertino.dart';

abstract class AppTextStyle {
  TextStyle get titleSmallBold;

  TextStyle get bodyMediumMedium;

  TextStyle get titleLargeBold;

  TextStyle get titleMediumMedium;

  TextStyle get bodyLargeBold;

  TextStyle get bodyLargeMedium;
}

class SmallTextStyles extends AppTextStyle {
  @override
  TextStyle get bodyLargeBold => TextStyle(fontSize: 14, fontWeight: FontWeight.bold);

  @override
  TextStyle get bodyLargeMedium => TextStyle(fontSize: 14, fontWeight: FontWeight.w500);

  @override
  TextStyle get bodyMediumMedium => TextStyle(fontSize: 12, fontWeight: FontWeight.w500);

  @override
  TextStyle get titleLargeBold => TextStyle(fontSize: 24, fontWeight: FontWeight.bold);

  @override
  TextStyle get titleMediumMedium => TextStyle(fontSize: 14, fontWeight: FontWeight.w500);

  @override
  TextStyle get titleSmallBold => TextStyle(fontSize: 16, fontWeight: FontWeight.bold);
}

class LargeTextStyles extends AppTextStyle {
  @override
  TextStyle get bodyLargeBold => TextStyle(fontSize: 16, fontWeight: FontWeight.bold);

  @override
  TextStyle get bodyLargeMedium => TextStyle(fontSize: 16, fontWeight: FontWeight.w500);

  @override
  TextStyle get bodyMediumMedium => TextStyle(fontSize: 14, fontWeight: FontWeight.w500);

  @override
  TextStyle get titleLargeBold => TextStyle(fontSize: 36, fontWeight: FontWeight.bold);

  @override
  TextStyle get titleMediumMedium => TextStyle(fontSize: 14, fontWeight: FontWeight.w500);

  @override
  TextStyle get titleSmallBold => TextStyle(fontSize: 18, fontWeight: FontWeight.bold);
}
