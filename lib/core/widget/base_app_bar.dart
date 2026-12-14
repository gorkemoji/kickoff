import 'package:flutter/services.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class BaseAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? titleWidget;
  final TextStyle? textStyle;
  final List<Widget>? actions;
  final Widget? leading;
  final double? leadingWidth;
  final Color? backgroundColor;
  final Color? iconColor;
  final SystemUiOverlayStyle? systemOverlayStyle;
  final double actionsRightPadding;

  const BaseAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.textStyle,
    this.actions,
    this.leading,
    this.leadingWidth = 86,
    this.backgroundColor = Colors.transparent,
    this.iconColor = AppColors.accent,
    this.systemOverlayStyle,
    this.actionsRightPadding = 16,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      title: titleWidget ?? (title != null ? Text(title!) : null),
      leading: leading != null ? Center(child: leading) : null,
      leadingWidth: leadingWidth,
      actions: actions,
      actionsPadding: .only(right: actionsRightPadding),
      titleTextStyle: textStyle ?? AppTypography.s18W600,
      iconTheme: IconThemeData(color: iconColor),
      actionsIconTheme: IconThemeData(color: iconColor),
      systemOverlayStyle: systemOverlayStyle ?? (iconColor == Colors.black ? SystemUiOverlayStyle.dark : null),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}