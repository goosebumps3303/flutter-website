import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:my_flutter_website/extensions.dart';
import 'package:my_flutter_website/style/app_size.dart';
import 'package:my_flutter_website/widgets/powered_by_flutter.dart';

import 'hero_buttons.dart';
import 'hero_image.dart';
import 'hero_texts.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const PoweredByFlutter(),

        context.isDesktop || context.isTablet
            ? const _LargeHero()
            : const _SmallHero(),
      ],
    );
  }
}

class _SmallHero extends StatelessWidget {
  const _SmallHero();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 140),
          child: const HeroImage(),
        ),

        Gap(Insets.xl),

        const HeroTexts(),

        Gap(Insets.xxl),

        SmallHeroButtons(),
      ],
    );
  }
}

class _LargeHero extends StatelessWidget {
  const _LargeHero();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: HeroImage()),

        Gap(Insets.xxxl),

        Expanded(
          flex: 2,
          child: Column(
            children: [const HeroTexts(), Gap(Insets.xxl), LargeHeroButtons()],
          ),
        ),
      ],
    );
  }
}
