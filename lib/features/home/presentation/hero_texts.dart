import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:my_flutter_website/extensions.dart';
import 'package:my_flutter_website/style/app_size.dart';
import 'package:my_flutter_website/widgets/seo_text.dart';
import 'package:seo_renderer/renderers/text_renderer/text_renderer_style.dart';

class HeroTexts extends StatelessWidget {
  const HeroTexts({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: context.isDesktopOrTablet ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        SEOText(
          context.texts.myName,
          textAlign: context.isDesktopOrTablet ? TextAlign.left : TextAlign.center,
          style: context.textStyle.titleLargeBold.copyWith(color: context.colorScheme.onBackground),
          textRendererStyle: TextRendererStyle.header1,
        ),

        Gap(Insets.sm),

        SEOText(
          context.texts.mobileAppDeveloper,
          textAlign: context.isDesktopOrTablet ? TextAlign.left : TextAlign.center,
          style: context.textStyle.titleMediumMedium.copyWith(color: context.colorScheme.onBackground),
          textRendererStyle: TextRendererStyle.header2,
        ),

        Gap(Insets.lg),

        SEOText(
          context.texts.mobileAppDeveloperDesc,
          textAlign: context.isDesktopOrTablet ? TextAlign.left : TextAlign.center,
          style: context.textStyle.bodyMediumMedium.copyWith(color: context.colorScheme.onSurface),
          textRendererStyle: TextRendererStyle.header3,
        ),
      ],
    );
  }
}
