import 'package:flutter/material.dart';
import 'package:manfaa_app/core/design_system/app_spacing.dart';

class AppEmptyWidget extends StatelessWidget {
  final String title;
  final String? message;
  final Widget? emptyIcon;
  final String? actionText;
  final VoidCallback? onAction;

  const AppEmptyWidget({
    super.key,
    required this.title,
    this.message,
    this.emptyIcon,
    this.actionText,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            emptyIcon ??
                Icon(
                  Icons.inbox_outlined,
                  size: AppSpacing.iconXl * 2,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
            SizedBox(height: AppSpacing.verticalLg),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
            if (message != null) ...[
              SizedBox(height: AppSpacing.verticalSm),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
            ],
            if (actionText != null && onAction != null) ...[
              SizedBox(height: AppSpacing.verticalLg),
              TextButton(onPressed: onAction, child: Text(actionText!)),
            ],
          ],
        ),
      ),
    );
  }
}
