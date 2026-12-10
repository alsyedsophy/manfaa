import 'package:manfaa_app/core/design_system/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool centerTitle;
  final Widget? titleWidget;

  const AppAppBar({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.centerTitle = true,
    this.titleWidget,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: titleWidget ?? Text(title ?? ''),
      leading: leading,
      actions: actions,
      centerTitle: centerTitle,
      toolbarHeight: AppSpacing.appBarHeight,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
        AppSpacing.appBarHeight,
      );
}