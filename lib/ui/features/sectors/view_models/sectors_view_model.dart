import 'package:flutter/foundation.dart';

import '../../../../domain/models/property_sector.dart';
import '../../../../l10n/app_language.dart';
import '../../../../l10n/clearzone_localized_catalog.dart';

class SectorsViewModel extends ChangeNotifier {
  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  List<PropertySector> sectorsFor(AppLanguage language) =>
      ClearzoneLocalizedCatalog.sectorsFor(language);

  PropertySector selectedSectorFor(AppLanguage language) =>
      sectorsFor(language)[_selectedIndex];

  void selectSector(int index) {
    final count = ClearzoneLocalizedCatalog.sectorsFor(AppLanguage.en).length;
    if (index < 0 || index >= count || _selectedIndex == index) {
      return;
    }
    _selectedIndex = index;
    notifyListeners();
  }
}
