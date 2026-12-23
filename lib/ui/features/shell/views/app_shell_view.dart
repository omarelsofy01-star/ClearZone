import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/clearzone_catalog_repository.dart';
import '../../../../l10n/app_language.dart';
import '../../../../l10n/clearzone_strings.dart';
import '../../../../l10n/locale_controller.dart';
import '../../../core/theme/clearzone_theme.dart';
import '../../../core/widgets/clearzone_logo.dart';
import '../../../core/widgets/language_switcher.dart';
import '../../contact/views/contact_view.dart';
import '../../home/views/home_view.dart';
import '../../requests/view_models/requests_view_model.dart';
import '../../requests/views/requests_view.dart';
import '../../sectors/view_models/sectors_view_model.dart';
import '../../sectors/views/sectors_view.dart';
import '../../services/view_models/services_view_model.dart';
import '../../services/views/services_view.dart';
import '../view_models/app_shell_view_model.dart';
import 'splash_view.dart';

class AppShellView extends StatelessWidget {
  const AppShellView({
    super.key,
    required this.shellViewModel,
    required this.localeController,
    required this.servicesViewModel,
    required this.sectorsViewModel,
    required this.requestsViewModel,
  });

  final AppShellViewModel shellViewModel;
  final LocaleController localeController;
  final ServicesViewModel servicesViewModel;
  final SectorsViewModel sectorsViewModel;
  final RequestsViewModel requestsViewModel;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return ListenableBuilder(
      listenable: Listenable.merge([shellViewModel, localeController]),
      builder: (context, _) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 420),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          child: shellViewModel.showSplash
              ? SplashView(
                  key: const ValueKey('splash'),
                  onComplete: shellViewModel.dismissSplash,
                )
              : LayoutBuilder(
                  key: ValueKey('shell-${localeController.language.code}'),
                  builder: (context, constraints) {
                    final isDesktop =
                        constraints.maxWidth >= ClearzoneTheme.desktopBreakpoint;
                    final body = _buildActivePage(shellViewModel.activeTab);

                    if (isDesktop) {
                      return Scaffold(
                        backgroundColor: ClearzoneColors.deepForest,
                        body: Row(
                          children: [
                            _DesktopSidebar(
                              activeTab: shellViewModel.activeTab,
                              currentLanguage: localeController.language,
                              onSelect: shellViewModel.selectTab,
                              onSelectLanguage: localeController.setLanguage,
                              onQuickRequest: () =>
                                  shellViewModel.openConsultationForm(),
                            ),
                            const VerticalDivider(
                              width: 1,
                              thickness: 1,
                              color: ClearzoneColors.forestBorder,
                            ),
                            Expanded(child: body),
                          ],
                        ),
                      );
                    }

                    return Scaffold(
                      backgroundColor: ClearzoneColors.deepForest,
                      appBar: AppBar(
                        backgroundColor: ClearzoneColors.forestDarker,
                        titleSpacing: 16,
                        title: const ClearzoneLogoLockup(
                          markSize: 22,
                          fontSize: 17,
                        ),
                        actions: [
                          LanguageMenuButton(
                            currentLanguage: localeController.language,
                            onSelected: localeController.setLanguage,
                          ),
                          const SizedBox(width: 8),
                          Padding(
                            padding: const EdgeInsetsDirectional.only(end: 12),
                            child: TextButton(
                              onPressed: () =>
                                  shellViewModel.openConsultationForm(),
                              style: TextButton.styleFrom(
                                foregroundColor: ClearzoneColors.deepForest,
                                backgroundColor: ClearzoneColors.emerald,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                shape: const StadiumBorder(),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: Text(
                                l10n.consultShort,
                                style: l10n.displayStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                        bottom: const PreferredSize(
                          preferredSize: Size.fromHeight(1),
                          child: Divider(
                            height: 1,
                            color: ClearzoneColors.forestBorder,
                          ),
                        ),
                      ),
                      body: body,
                      bottomNavigationBar: Container(
                        decoration: const BoxDecoration(
                          color: ClearzoneColors.forestDarker,
                          border: Border(
                            top: BorderSide(
                              color: ClearzoneColors.forestBorder,
                              width: 1,
                            ),
                          ),
                        ),
                        child: NavigationBar(
                          height: 68,
                          backgroundColor: Colors.transparent,
                          indicatorColor:
                              ClearzoneColors.emerald.withValues(alpha: 0.2),
                          labelBehavior:
                              NavigationDestinationLabelBehavior.alwaysShow,
                          selectedIndex: shellViewModel.activeTab.index,
                          onDestinationSelected: (index) =>
                              shellViewModel.selectTab(AppTab.values[index]),
                          destinations: [
                            for (final tab in AppTab.values)
                              NavigationDestination(
                                icon: Icon(
                                  tab.icon,
                                  color: ClearzoneColors.textMuted,
                                ),
                                selectedIcon: Icon(
                                  tab.selectedIcon,
                                  color: ClearzoneColors.emerald,
                                ),
                                label: l10n.tabLabel(tab),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }

  Widget _buildActivePage(AppTab tab) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 240),
      child: switch (tab) {
        AppTab.home => HomeView(
            key: const ValueKey('home'),
            onNavigateTab: shellViewModel.selectTab,
            onRequestService: (serviceId) =>
                shellViewModel.openConsultationForm(serviceId: serviceId),
          ),
        AppTab.services => ServicesView(
            key: const ValueKey('services'),
            viewModel: servicesViewModel,
            onRequestService: (serviceId) =>
                shellViewModel.openConsultationForm(serviceId: serviceId),
          ),
        AppTab.sectors => SectorsView(
            key: const ValueKey('sectors'),
            viewModel: sectorsViewModel,
            onRequestConsultation: ({String? serviceId, String? propertyType}) =>
                shellViewModel.openConsultationForm(
              serviceId: serviceId,
              propertyType: propertyType,
            ),
          ),
        AppTab.requests => RequestsView(
            key: const ValueKey('requests'),
            viewModel: requestsViewModel,
            shellViewModel: shellViewModel,
          ),
        AppTab.contact => ContactView(
            key: const ValueKey('contact'),
            onRequestConsultation: () => shellViewModel.openConsultationForm(),
          ),
      },
    );
  }
}

class _DesktopSidebar extends StatelessWidget {
  const _DesktopSidebar({
    required this.activeTab,
    required this.currentLanguage,
    required this.onSelect,
    required this.onSelectLanguage,
    required this.onQuickRequest,
  });

  final AppTab activeTab;
  final AppLanguage currentLanguage;
  final ValueChanged<AppTab> onSelect;
  final ValueChanged<AppLanguage> onSelectLanguage;
  final VoidCallback onQuickRequest;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Container(
      width: 260,
      color: ClearzoneColors.forestDarker,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ClearzoneLogoLockup(markSize: 30, fontSize: 21),
                const SizedBox(height: 10),
                Text(
                  l10n.tagline,
                  style: l10n.displayStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 3.0,
                    color: ClearzoneColors.mint,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          LanguageSegmentedBar(
            currentLanguage: currentLanguage,
            onSelected: onSelectLanguage,
          ),
          const SizedBox(height: 24),
          for (final tab in AppTab.values) ...[
            _SidebarItem(
              tab: tab,
              selected: activeTab == tab,
              onTap: () => onSelect(tab),
            ),
            const SizedBox(height: 6),
          ],
          const Spacer(),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: ClearzoneColors.forestSurface.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: ClearzoneColors.forestBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.regionalPresence,
                  style: l10n.displayStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.4,
                    color: ClearzoneColors.mint,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.regionsSummary,
                  style: l10n.bodyStyle(
                    fontSize: 12.5,
                    color: ClearzoneColors.textWhite,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: onQuickRequest,
                    style: FilledButton.styleFrom(
                      backgroundColor: ClearzoneColors.emerald,
                      foregroundColor: ClearzoneColors.deepForest,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(
                        vertical: 11,
                        horizontal: 10,
                      ),
                      textStyle: l10n.displayStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    child: Text(
                      l10n.requestConsultation,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ClearzoneCatalogRepository.email,
                    style: l10n.bodyStyle(
                      fontSize: 11.5,
                      color: ClearzoneColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    ClearzoneCatalogRepository.phone,
                    style: l10n.bodyStyle(
                      fontSize: 11.5,
                      color: ClearzoneColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  const _SidebarItem({
    required this.tab,
    required this.selected,
    required this.onTap,
  });

  final AppTab tab;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Material(
      color: selected
          ? ClearzoneColors.emerald.withValues(alpha: 0.16)
          : Colors.transparent,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: selected
                ? Border.all(
                    color: ClearzoneColors.emerald.withValues(alpha: 0.5),
                  )
                : null,
          ),
          child: Row(
            children: [
              Icon(
                selected ? tab.selectedIcon : tab.icon,
                size: 20,
                color: selected
                    ? ClearzoneColors.emerald
                    : ClearzoneColors.textMuted,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.tabLabel(tab),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: l10n.displayStyle(
                    fontSize: 13.5,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                    letterSpacing: 0.4,
                    color: selected
                        ? ClearzoneColors.textWhite
                        : ClearzoneColors.textBody,
                  ),
                ),
              ),
              if (selected)
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: ClearzoneColors.emerald,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
