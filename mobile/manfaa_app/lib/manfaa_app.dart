import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manfaa_app/core/design_system/app_theme.dart';
import 'package:manfaa_app/core/localization/cubit/locale_cubit.dart';
import 'package:manfaa_app/core/localization/transilation.dart';
import 'package:manfaa_app/core/routing/app_router.dart';
import 'package:material_ui/material_ui.dart';

class ManfaaApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyLocalization(
      path: translationsPath,
      supportedLocales: supportedLocales,
      fallbackLocale: fallbackLocale,
      saveLocale: true,
      useOnlyLangCode: true,
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return BlocProvider(
            create: (context) => LocaleCubit(initialLocale: context.locale),
            child: MaterialApp.router(
              debugShowCheckedModeBanner: false,
              locale: context.locale,
              supportedLocales: context.supportedLocales,
              localizationsDelegates: context.localizationDelegates,
              title: "Manfaa",
              theme: AppTheme.light,
              routerConfig: AppRouter.create(),
            ),
          );
        },
      ),
    );
  }
}
