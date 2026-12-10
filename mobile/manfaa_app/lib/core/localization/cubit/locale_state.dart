import 'package:material_ui/material_ui.dart';

class LocaleState {
  final Locale locale;

  const LocaleState({required this.locale});

  bool get isArabic => locale.languageCode == 'ar';

  bool get isEnglish => locale.languageCode == 'en';
}
