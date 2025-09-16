import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:my_flutter_website/extensions.dart';

class PoweredByFlutter extends StatelessWidget {
  const PoweredByFlutter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FlutterLogo(size: 24.0),

        const Gap(8),

        Text(
          context.texts.poweredByFlutter,
          style: context.textStyle.bodyMediumMedium.copyWith(
            color: context.colorScheme.onBackground,
          ),
        ),
      ],
    );
  }
}
