import 'package:flutter/services.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/model/base_app_bar_model.dart';
import 'package:material_ui/material_ui.dart';

class BaseAppBar extends StatelessWidget implements PreferredSizeWidget {
  final BaseAppBarModel model;

  const BaseAppBar({
    super.key,
    required this.model
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: model.backgroundColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      title: model.titleWidget ?? (model.title != null ? Text(model.title!) : null),
      leading: model.leading != null ? Center(child: model.leading) : null,
      leadingWidth: model.leadingWidth,
      actions: model.actions,
      actionsPadding: .only(right: model.actionsRightPadding),
      titleTextStyle: model.textStyle ?? AppTypography.s18W600,
      iconTheme: IconThemeData(color: model.iconColor),
      actionsIconTheme: IconThemeData(color: model.iconColor),
      systemOverlayStyle: model.systemOverlayStyle ?? (model.iconColor == Colors.black ? SystemUiOverlayStyle.dark : null),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}