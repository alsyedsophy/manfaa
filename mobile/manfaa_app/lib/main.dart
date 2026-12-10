import 'package:easy_localization/easy_localization.dart';
import 'package:manfaa_app/core/di/dependency_injection.dart';
import 'package:manfaa_app/manfaa_app.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await EasyLocalization.ensureInitialized();
  await init();
  runApp(const ManfaaApp());
}


