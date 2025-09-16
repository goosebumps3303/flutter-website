import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:my_flutter_website/extensions.dart';
import 'package:my_flutter_website/widgets/styled_button.dart';

import '../../../style/app_size.dart';

class LargeHeroButtons extends StatelessWidget {
  const LargeHeroButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        PrimaryButton(title: context.texts.courses),

        Gap(Insets.lg),

        OutlineButton(title: context.texts.cooperationRequest),
      ],
    );
  }
}

class SmallHeroButtons extends StatelessWidget {
  const SmallHeroButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: PrimaryButton(title: context.texts.courses),
        ),

        Gap(Insets.lg),

        SizedBox(
          width: double.infinity,
          child: OutlineButton(title: context.texts.cooperationRequest),
        )

      ],
    );
  }
}
