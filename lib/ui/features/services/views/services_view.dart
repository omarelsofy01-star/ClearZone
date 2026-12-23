import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/service_item.dart';
import '../../../../l10n/clearzone_strings.dart';
import '../../../core/theme/clearzone_theme.dart';
import '../../../core/widgets/brand_primitives.dart';
import '../view_models/services_view_model.dart';
import 'service_detail_sheet.dart';

class ServicesView extends StatefulWidget {
  const ServicesView({
    super.key,
    required this.viewModel,
    required this.onRequestService,
  });

  final ServicesViewModel viewModel;
  final ValueChanged<String> onRequestService;

  @override
  State<ServicesView> createState() => _ServicesViewState();
}

class _ServicesViewState extends State<ServicesView> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController =
        TextEditingController(text: widget.viewModel.searchQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final services = widget.viewModel.filteredServicesFor(l10n.language);
        return LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 760;
            final crossAxisCount = constraints.maxWidth >= 1060
                ? 3
                : (constraints.maxWidth >= 680 ? 2 : 1);

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                isWide ? 36 : 18,
                isWide ? 30 : 20,
                isWide ? 36 : 18,
                40,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: ClearzoneTheme.maxContentWidth,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AccentBarHeading(
                        title: l10n.servicesScreenTitle,
                        subtitle: l10n.servicesScreenSubtitle,
                        fontSize: 22,
                      ),
                      const SizedBox(height: 22),
                      TextField(
                        controller: _searchController,
                        onChanged: widget.viewModel.updateSearchQuery,
                        style: l10n.bodyStyle(
                          color: ClearzoneColors.textWhite,
                          fontSize: 14.5,
                        ),
                        decoration: InputDecoration(
                          hintText: l10n.searchHint,
                          prefixIcon: const Icon(
                            Icons.search_rounded,
                            color: ClearzoneColors.mint,
                          ),
                          suffixIcon: widget.viewModel.searchQuery.isNotEmpty
                              ? IconButton(
                                  onPressed: () {
                                    _searchController.clear();
                                    widget.viewModel.updateSearchQuery('');
                                  },
                                  icon: const Icon(
                                    Icons.clear_rounded,
                                    color: ClearzoneColors.textMuted,
                                  ),
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          for (final category in ServiceCategory.values)
                            ChoiceChip(
                              label: Text(l10n.categoryLabel(category)),
                              selected:
                                  widget.viewModel.selectedCategory == category,
                              onSelected: (_) =>
                                  widget.viewModel.selectCategory(category),
                              selectedColor: ClearzoneColors.emerald,
                              backgroundColor: ClearzoneColors.forestDarker,
                              checkmarkColor: ClearzoneColors.deepForest,
                              side: BorderSide(
                                color:
                                    widget.viewModel.selectedCategory == category
                                        ? ClearzoneColors.emerald
                                        : ClearzoneColors.forestBorder,
                              ),
                              labelStyle: l10n.displayStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color:
                                    widget.viewModel.selectedCategory == category
                                        ? ClearzoneColors.deepForest
                                        : ClearzoneColors.textBody,
                              ),
                              shape: const StadiumBorder(),
                            ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      if (services.isEmpty)
                        Container(
                          padding: const EdgeInsets.all(36),
                          decoration: BoxDecoration(
                            color: ClearzoneColors.forestSurface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: ClearzoneColors.forestBorder,
                            ),
                          ),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.search_off_rounded,
                                size: 40,
                                color: ClearzoneColors.mint,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                l10n.noMatchingServices,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 14),
                              PillOutlineButton(
                                label: l10n.clearFilters,
                                onPressed: () {
                                  _searchController.clear();
                                  widget.viewModel.clearFilters();
                                },
                              ),
                            ],
                          ),
                        )
                      else if (crossAxisCount == 1)
                        Column(
                          children: [
                            for (var i = 0; i < services.length; i++) ...[
                              _ServiceCatalogCard(
                                service: services[i],
                                onTap: () => showServiceDetailSheet(
                                  context: context,
                                  service: services[i],
                                  onRequestService: () =>
                                      widget.onRequestService(services[i].id),
                                ),
                              ),
                              if (i < services.length - 1)
                                const SizedBox(height: 16),
                            ],
                          ],
                        )
                      else
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: services.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            crossAxisSpacing: 18,
                            mainAxisSpacing: 18,
                            mainAxisExtent: 364,
                          ),
                          itemBuilder: (context, index) {
                            final service = services[index];
                            return _ServiceCatalogCard(
                              service: service,
                              onTap: () => showServiceDetailSheet(
                                context: context,
                                service: service,
                                onRequestService: () =>
                                    widget.onRequestService(service.id),
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _ServiceCatalogCard extends StatelessWidget {
  const _ServiceCatalogCard({
    required this.service,
    required this.onTap,
  });

  final ServiceItem service;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Material(
      color: ClearzoneColors.forestSurface,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: ClearzoneColors.forestBorder),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (service.imageAsset != null)
                SizedBox(
                  height: 146,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(service.imageAsset!, fit: BoxFit.cover),
                      PositionedDirectional(
                        top: 12,
                        start: 12,
                        child: _CategoryBadge(
                          label: l10n.categoryLabel(service.category),
                        ),
                      ),
                    ],
                  ),
                )
              else
                Container(
                  height: 146,
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        ClearzoneColors.forestDarker,
                        ClearzoneColors.forestElevated,
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _CategoryBadge(
                        label: l10n.categoryLabel(service.category),
                      ),
                      Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color:
                              ClearzoneColors.emerald.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color:
                                ClearzoneColors.emerald.withValues(alpha: 0.45),
                          ),
                        ),
                        child: Icon(
                          service.icon,
                          size: 28,
                          color: ClearzoneColors.mint,
                        ),
                      ),
                    ],
                  ),
                ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        service.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: l10n.displayStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: ClearzoneColors.textWhite,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: Text(
                          service.summary,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: l10n.bodyStyle(
                            fontSize: 13.2,
                            color: ClearzoneColors.textBody,
                            height: 1.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              service.slaLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: l10n.bodyStyle(
                                fontSize: 11.5,
                                color: ClearzoneColors.mint,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            size: 16,
                            color: ClearzoneColors.emerald,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryBadge extends StatelessWidget {
  const _CategoryBadge({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: ClearzoneColors.forestDarker.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: ClearzoneColors.mint.withValues(alpha: 0.45),
        ),
      ),
      child: Text(
        l10n.maybeUpper(label),
        style: l10n.displayStyle(
          fontSize: 9.5,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.0,
          color: ClearzoneColors.mint,
        ),
      ),
    );
  }
}
