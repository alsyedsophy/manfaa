import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AppLoading extends StatelessWidget {
  final Widget child;
  final bool enabled;

  const AppLoading({super.key, required this.child, this.enabled = true});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(enabled: enabled, child: child);
  }
}
