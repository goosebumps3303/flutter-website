import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:my_flutter_website/extensions.dart';
import 'package:my_flutter_website/widgets/seo_text.dart';
import 'package:my_flutter_website/widgets/styled_card.dart';
import 'package:seo_renderer/renderers/text_renderer/text_renderer_style.dart';

class CourseItem extends StatelessWidget {
  const CourseItem({super.key});

  @override
  Widget build(BuildContext context) {
    return StyledCard(
      child: AspectRatio(
        aspectRatio: 0.7,
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 1.5,
              child: Image.network(
                'https://dummyimage.com/350x250/33cc99/fff',
                fit: BoxFit.cover,
              ),
            ),

            Gap(24),

            SEOText(
              'Random text',
              style: context.textStyle.bodyLargeBold.copyWith(
                color: context.colorScheme.onBackground,
              ),
              textRendererStyle: TextRendererStyle.header4,
            ),

            Gap(24),

            Expanded(
              child: SEOText(
                'Some description text for testing',
                style: context.textStyle.bodyMediumMedium.copyWith(
                  color: context.colorScheme.onSurface,
                ),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
