import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_flutter_website/constants/app_icon.dart';
import 'package:my_flutter_website/extensions.dart';
import 'package:my_flutter_website/widgets/app_bar/my_app_bar.dart';
import 'package:my_flutter_website/widgets/powered_by_flutter.dart';

class MyFooter extends StatelessWidget {
  const MyFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.theme.appBarTheme.backgroundColor,
      padding: EdgeInsets.all(context.insets.padding),
      child: Column(
        children: [
          context.isDesktop ? _DesktopFooter() : _MobileFooter(),

          const Divider(height: 24),

          const PoweredByFlutter(),
        ],
      ),
    );
  }
}

class _MobileFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(children: [AppLogo(), SmallMenu(), Center(child: _FooterLinks())]);
  }
}

class _DesktopFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [AppLogo(), Spacer(), LargeMenu(), Spacer(), _FooterLinks()],
    );
  }
}

class _FooterLinks extends StatelessWidget {
  const _FooterLinks();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _FooterLinkItem(onPressed: () {}, icon: AppIcon.youtube),
        _FooterLinkItem(onPressed: () {}, icon: AppIcon.linkedin),
        _FooterLinkItem(onPressed: () {}, icon: AppIcon.github),
        _FooterLinkItem(onPressed: () {}, icon: AppIcon.instagram),
      ],
    );
  }
}

class _FooterLinkItem extends StatelessWidget {
  const _FooterLinkItem({required this.onPressed, required this.icon});

  final VoidCallback onPressed;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: SvgPicture.asset(
        icon,
        colorFilter: ColorFilter.mode(
          context.colorScheme.onBackground,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
