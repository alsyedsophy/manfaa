import 'package:manfaa_app/core/design_system/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class AppSearchField extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onFilterPressed;
  final Widget? searchIcon;
  final Widget? filterIcon;

  const AppSearchField({
    super.key,
    this.controller,
    required this.hint,
    this.onChanged,
    this.onFilterPressed,
    this.searchIcon,
    this.filterIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: searchIcon ?? const Icon(Icons.search),
              contentPadding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            ),
          ),
        ),
        if (onFilterPressed != null) ...[
          SizedBox(width: AppSpacing.sm),
          IconButton(
            onPressed: onFilterPressed,
            icon: filterIcon ?? const Icon(Icons.tune),
          ),
        ],
      ],
    );
  }
}
