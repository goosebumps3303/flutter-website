import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:my_flutter_website/extensions.dart';
import 'package:my_flutter_website/widgets/home_title_subtitle.dart';
import 'package:my_flutter_website/widgets/styled_card.dart';

const expLen = 6;
const expPointsSize = 16.0;
const expScaleFactor = 150.0;
const expPointsFactor = expHeight / 2 - expPointsSize / 2;

class ExperiencesBody extends StatelessWidget {
  const ExperiencesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeTitleSubtitle(
          title: context.texts.experiences,
          subtitle: context.texts.experiencesDescription,
        ),

        const Gap(32),

        context.isDesktop ? DesktopExperiencesBody() : MobileExperiencesBody(),
      ],
    );
  }
}

class DesktopExperiencesBody extends StatelessWidget {
  const DesktopExperiencesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: expLen * expScaleFactor + expScaleFactor,
      child: Stack(
        children: [
          Center(
            child: Container(
              width: 3,
              height: expLen * expScaleFactor + expScaleFactor,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    context.colorScheme.primary.withValues(alpha: 0),
                    context.colorScheme.primary,
                    context.colorScheme.primary.withValues(alpha: 0),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          for (int i = 0; i < expLen; i++) ...[
            if (i.isEven)
              Positioned(
                top: i * 150.0,
                right: 400,
                left: 0,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ExperienceItem(),

                    SizedBox(
                      width: 100,
                      child: DottedLine(
                        dashColor: context.colorScheme.onBackground,
                      ),
                    ),
                  ],
                ),
              )
            else
              Positioned(
                top: i * 150.0,
                left: 400,
                right: 0,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 100,
                      child: DottedLine(
                        dashColor: context.colorScheme.onBackground,
                      ),
                    ),
                    ExperienceItem(),
                  ],
                ),
              ),

            Positioned(
              top: i * expScaleFactor + expPointsFactor,
              right: 0,
              left: 0,
              child: Container(
                alignment: Alignment.center,
                width: expPointsSize,
                height: expPointsSize,
                decoration: BoxDecoration(
                  color: context.colorScheme.onSurface.withValues(alpha: 0.25),
                  shape: BoxShape.circle,
                ),
                child: Container(
                  width: expPointsSize / 2,
                  height: expPointsSize / 2,
                  decoration: BoxDecoration(
                    color: context.colorScheme.onSurface.withValues(alpha: 0.8),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class MobileExperiencesBody extends StatelessWidget {
  const MobileExperiencesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          ExperienceItem(),

          SizedBox(
            height: 60,
            child: DottedLine(dashColor: Colors.white,direction: Axis.vertical,),
          ),

          ExperienceItem(),

          SizedBox(
            height: 60,
            child: DottedLine(dashColor: Colors.white,direction: Axis.vertical,),
          ),

          ExperienceItem(),

          SizedBox(
            height: 60,
            child: DottedLine(dashColor: Colors.white,direction: Axis.vertical,),
          ),
          ExperienceItem(),

          SizedBox(
            height: 60,
            child: DottedLine(dashColor: Colors.white,direction: Axis.vertical,),
          ),
          ExperienceItem(),
        ],
      ),
    );
  }
}

const expWidth = 300.0;
const expHeight = 230.0;

class ExperienceItem extends StatelessWidget {
  const ExperienceItem({super.key});

  @override
  Widget build(BuildContext context) {
    return StyledCard(
      width: expWidth,
      height: expHeight,
      borderEffect: true,
      child: Column(
        children: [
          Text(
            'Experience Title',
            style: context.textStyle.bodyLargeBold.copyWith(
              color: context.colorScheme.onBackground,
            ),
          ),

          Expanded(
            child: Column(
              children: [
                _ExperienceDescriptionItem(),
                _ExperienceDescriptionItem(),
                _ExperienceDescriptionItem(),
                _ExperienceDescriptionItem(),
                _ExperienceDescriptionItem(),
              ],
            ),
          ),

          Text(
            'Description',
            style: context.textStyle.bodyMediumMedium.copyWith(
              color: context.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class _ExperienceDescriptionItem extends StatelessWidget {
  const _ExperienceDescriptionItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 4,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.colorScheme.onBackground,
          ),
        ),

        const Gap(6),

        Expanded(
          child: Text(
            'Description item',
            style: context.textStyle.bodyMediumMedium.copyWith(
              color: context.colorScheme.onSurface,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
