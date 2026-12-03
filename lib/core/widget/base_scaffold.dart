import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class BaseScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final DecorationImage? backgroundImage;
  final LinearGradient? gradient;
  final Color? backgroundColor;
  final bool extendBodyBehindAppBar;
  final bool extendBody;
  final bool withSafeArea;
  final bool withSafeAreaBottom;

  const BaseScaffold({super.key, this.appBar, required this.body, this.bottomNavigationBar,
    this.floatingActionButton,
    this.backgroundImage,
    this.gradient,
    this.backgroundColor,
    this.extendBodyBehindAppBar = false,
    this.extendBody = false,
    this.withSafeArea = false,
    this.withSafeAreaBottom = true,
  });

  @override
  Widget build(BuildContext context) {
    final safeBody = withSafeArea
        ? SafeArea(bottom: withSafeAreaBottom, child: body).paddingSymmetric(horizontal: 20)
        : body;
    final hasDecoration = gradient != null || backgroundImage != null;

    return Scaffold(
      backgroundColor: hasDecoration ? Colors.transparent : backgroundColor,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
      extendBody: extendBody,
      appBar: appBar,
      body: hasDecoration
          ? Container(width: double.infinity, height: double.infinity, decoration: BoxDecoration(image: backgroundImage, gradient: gradient),
              child: safeBody,
            )
          : safeBody,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}