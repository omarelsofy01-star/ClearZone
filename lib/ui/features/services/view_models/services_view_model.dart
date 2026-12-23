import 'package:flutter/foundation.dart';

import '../../../../domain/models/service_item.dart';
import '../../../../l10n/app_language.dart';
import '../../../../l10n/clearzone_localized_catalog.dart';

class ServicesViewModel extends ChangeNotifier {
  ServiceCategory _selectedCategory = ServiceCategory.all;
  ServiceCategory get selectedCategory => _selectedCategory;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  List<ServiceItem> filteredServicesFor(AppLanguage language) {
    final query = _searchQuery.trim().toLowerCase();
    return ClearzoneLocalizedCatalog.servicesFor(language).where((service) {
      final matchesCategory = _selectedCategory == ServiceCategory.all ||
          service.category == _selectedCategory;
      if (!matchesCategory) return false;
      if (query.isEmpty) return true;
      return service.title.toLowerCase().contains(query) ||
          service.summary.toLowerCase().contains(query) ||
          service.deliverables.any((d) => d.toLowerCase().contains(query));
    }).toList();
  }

  List<ServiceItem> get filteredServices =>
      filteredServicesFor(AppLanguage.en);

  void selectCategory(ServiceCategory category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void updateSearchQuery(String value) {
    if (_searchQuery == value) return;
    _searchQuery = value;
    notifyListeners();
  }

  void clearFilters() {
    _selectedCategory = ServiceCategory.all;
    _searchQuery = '';
    notifyListeners();
  }
}
