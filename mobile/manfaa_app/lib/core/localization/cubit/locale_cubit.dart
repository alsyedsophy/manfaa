import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'locale_state.dart';

class LocaleCubit extends Cubit<LocaleState> {
  LocaleCubit({
    required Locale initialLocale,
  }) : super(LocaleState(locale: initialLocale));

  Future<void> changeLocale(
    BuildContext context,
    Locale locale,
  ) async {
    if (state.locale == locale) return;

    await context.setLocale(locale);

    emit(LocaleState(locale: locale));
  }

  Future<void> changeToArabic(BuildContext context) async {
    await changeLocale(context, const Locale('ar'));
  }

  Future<void> changeToEnglish(BuildContext context) async {
    await changeLocale(context, const Locale('en'));
  }
}