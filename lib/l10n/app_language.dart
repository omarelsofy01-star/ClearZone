import 'package:material_ui/material_ui.dart';

enum AppLanguage {
  en(
    code: 'en',
    shortLabel: 'EN',
    nativeLabel: 'English',
    isRtl: false,
  ),
  ar(
    code: 'ar',
    shortLabel: 'عربي',
    nativeLabel: 'العربية',
    isRtl: true,
  ),
  tr(
    code: 'tr',
    shortLabel: 'TR',
    nativeLabel: 'Türkçe',
    isRtl: false,
  );

  const AppLanguage({
    required this.code,
    required this.shortLabel,
    required this.nativeLabel,
    required this.isRtl,
  });

  final String code;
  final String shortLabel;
  final String nativeLabel;
  final bool isRtl;

  Locale get locale => Locale(code);

  static AppLanguage fromCode(String? code) {
    return AppLanguage.values.firstWhere(
      (lang) => lang.code == code,
      orElse: () => AppLanguage.en,
    );
  }
}
