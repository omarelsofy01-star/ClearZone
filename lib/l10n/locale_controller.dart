import 'package:material_ui/material_ui.dart';

import '../data/services/local_storage_service.dart';
import 'app_language.dart';

class LocaleController extends ChangeNotifier {
  LocaleController({
    required this._storageService,
    AppLanguage initialLanguage = AppLanguage.en,
  }) : _language = initialLanguage;

  final LocalStorageService _storageService;
  static const String _storageKey = 'clearzone_language_v1';

  AppLanguage _language;
  AppLanguage get language => _language;
  Locale get locale => _language.locale;
  bool get isRtl => _language.isRtl;

  Future<void> loadSavedLanguage() async {
    final savedCode = await _storageService.readString(_storageKey);
    if (savedCode == null || savedCode.isEmpty) return;
    final parsed = AppLanguage.fromCode(savedCode);
    if (parsed == _language) return;
    _language = parsed;
    notifyListeners();
  }

  Future<void> setLanguage(AppLanguage next) async {
    if (_language == next) return;
    _language = next;
    notifyListeners();
    await _storageService.writeString(_storageKey, next.code);
  }
}
