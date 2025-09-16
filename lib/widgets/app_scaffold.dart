import 'package:flutter/material.dart';
import 'package:my_flutter_website/extensions.dart';
import 'package:my_flutter_website/style/app_size.dart';
import 'package:my_flutter_website/widgets/app_bar/my_app_bar.dart';
import 'package:my_flutter_website/widgets/background_blur.dart';
import 'package:my_flutter_website/widgets/my_footer.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({super.key, required this.slivers});

  final List<Widget> slivers;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const BackgroundBlur(),

          Align(
            alignment: Alignment.topCenter,
            child: Container(
              constraints: BoxConstraints(maxWidth: Insets.maxWidth),
              padding: EdgeInsets.only(top: context.insets.appBarHeight),
              child: CustomScrollView(
                slivers: [
                  ...slivers,
                  const SliverToBoxAdapter(child: MyFooter())
                ],
              ),
            ),
          ),

          const MyAppBar(),
        ],
      ),
    );
  }
}
