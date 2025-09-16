import 'package:flutter/material.dart';
import 'package:my_flutter_website/app_text_styles.dart';
import 'package:my_flutter_website/l10n/app_localizations.dart';
import 'package:my_flutter_website/style/app_size.dart';

enum FormFactorType { mobile, tablet, desktop }

extension StyledContext on BuildContext {
  MediaQueryData get mq => MediaQuery.of(this);

  double get width => mq.size.width;

  double get height => mq.size.height;

  ThemeData get theme => Theme.of( this);


  FormFactorType get formFactor {
    if (width < 600) return FormFactorType.mobile;
    if (width < 900) return FormFactorType.tablet;
    return FormFactorType.desktop;
  }

  bool get isMobile => formFactor == FormFactorType.mobile;

  bool get isTablet => formFactor == FormFactorType.tablet;

  bool get isDesktop => formFactor == FormFactorType.desktop;

  bool get isDesktopOrTablet => isDesktop || isTablet;

  AppTextStyle get textStyle {
    // Desktop
    if (formFactor == FormFactorType.desktop) return LargeTextStyles();

    // Mobile & Tablet
    return SmallTextStyles();
  }

  AppInsets get insets {
    // Mobile
    if (formFactor == FormFactorType.mobile) return SmallInsets();

    // Desktop & Tablet
    return LargeInsets();
  }

  AppLocalizations get texts => AppLocalizations.of(this) ?? lookupAppLocalizations(const Locale("en"));



  ColorScheme get colorScheme => theme.colorScheme;
}
