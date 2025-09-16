import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:my_flutter_website/extensions.dart';
import 'package:my_flutter_website/widgets/styled_card.dart';

class TestimonyItem extends StatelessWidget {
  const TestimonyItem({super.key});

  @override
  Widget build(BuildContext context) {
    return StyledCard(
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 40,
                height: 40,
                child: CircleAvatar(
                  backgroundImage: Image.network('https://picsum.photos/80/80').image,
                ),
              ),

              const Gap(16),

              Expanded(
                child: Text(
                  'Testimony Name',
                  style: context.textStyle.bodyLargeBold.copyWith(
                    color: context.colorScheme.onBackground,
                  ),
                ),
              ),
            ],
          ),

          const Gap(16),

          Text(
            'Text of Testimony',
            style: context.textStyle.bodyMediumMedium.copyWith(
              color: context.colorScheme.onBackground,
            ),
          ),
        ],
      ),
    );
  }
}
