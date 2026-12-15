import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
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
  final bool? resizeToAvoidBottomInset;

  const BaseScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.backgroundImage,
    this.gradient,
    this.backgroundColor = AppColors.bgDark,
    this.extendBodyBehindAppBar = false,
    this.extendBody = false,
    this.withSafeArea = false,
    this.resizeToAvoidBottomInset = false,
  });

  @override
  Widget build(BuildContext context) {
    final safeBody = withSafeArea
        ? SafeArea(
            bottom: false,
            top: true,
            left: false,
            right: false,
            child: body.paddingSymmetric(horizontal: AppSpacing.xl.value),
          )
        : body;
    final hasDecoration = gradient != null || backgroundImage != null;

    return Scaffold(
      backgroundColor: backgroundColor,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
      extendBody: extendBody,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      appBar: appBar,
      body: hasDecoration
          ? Container(
              width: .infinity,
              height: .infinity,
              decoration: BoxDecoration(image: backgroundImage, gradient: gradient),
              child: safeBody,
            )
          : safeBody,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}