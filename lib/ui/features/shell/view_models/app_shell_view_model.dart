import 'package:material_ui/material_ui.dart';

enum AppTab {
  home('Home', Icons.home_outlined, Icons.home_rounded),
  services('Services', Icons.grid_view_outlined, Icons.grid_view_rounded),
  sectors('Sectors', Icons.hub_outlined, Icons.hub_rounded),
  requests('Requests', Icons.assignment_outlined, Icons.assignment_rounded),
  contact('Contact', Icons.mail_outline_rounded, Icons.mail_rounded);

  const AppTab(this.label, this.icon, this.selectedIcon);
  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

class AppShellViewModel extends ChangeNotifier {
  AppTab _activeTab = AppTab.home;
  AppTab get activeTab => _activeTab;

  bool _showSplash = true;
  bool get showSplash => _showSplash;

  String? _pendingServiceId;
  String? get pendingServiceId => _pendingServiceId;

  String? _pendingPropertyType;
  String? get pendingPropertyType => _pendingPropertyType;

  void dismissSplash() {
    if (!_showSplash) return;
    _showSplash = false;
    notifyListeners();
  }

  void selectTab(AppTab tab) {
    if (_activeTab == tab) return;
    _activeTab = tab;
    notifyListeners();
  }

  void openConsultationForm({
    String? serviceId,
    String? propertyType,
  }) {
    _pendingServiceId = serviceId;
    _pendingPropertyType = propertyType;
    _activeTab = AppTab.requests;
    notifyListeners();
  }

  void clearPendingPrefill() {
    _pendingServiceId = null;
    _pendingPropertyType = null;
  }
}
