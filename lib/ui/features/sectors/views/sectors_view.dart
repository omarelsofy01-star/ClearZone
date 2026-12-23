import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/property_sector.dart';
import '../../../../l10n/clearzone_localized_catalog.dart';
import '../../../../l10n/clearzone_strings.dart';
import '../../../core/theme/clearzone_theme.dart';
import '../../../core/widgets/brand_primitives.dart';
import '../../../core/widgets/clearzone_logo.dart';
import '../../../core/widgets/sparkle_motifs.dart';
import '../view_models/sectors_view_model.dart';

class SectorsView extends StatelessWidget {
  const SectorsView({
    super.key,
    required this.viewModel,
    required this.onRequestConsultation,
  });

  final SectorsViewModel viewModel;
  final void Function({String? serviceId, String? propertyType})
      onRequestConsultation;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final sectors = viewModel.sectorsFor(l10n.language);
        final selected = viewModel.selectedSectorFor(l10n.language);

        return LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 820;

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
                      MintSectionBanner(
                        title: l10n.sectorsBannerTitle,
                        subtitle: l10n.sectorsBannerSubtitle,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 28,
                        ),
                      ),
                      const SizedBox(height: 26),
                      if (isWide)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 11,
                              child: _SectorDiagramPanel(
                                sectors: sectors,
                                selectedIndex: viewModel.selectedIndex,
                                onSelect: viewModel.selectSector,
                              ),
                            ),
                            const SizedBox(width: 22),
                            Expanded(
                              flex: 10,
                              child: _SectorDetailPanel(
                                sector: selected,
                                onRequestConsultation: onRequestConsultation,
                              ),
                            ),
                          ],
                        )
                      else ...[
                        _SectorDiagramPanel(
                          sectors: sectors,
                          selectedIndex: viewModel.selectedIndex,
                          onSelect: viewModel.selectSector,
                        ),
                        const SizedBox(height: 18),
                        _SectorDetailPanel(
                          sector: selected,
                          onRequestConsultation: onRequestConsultation,
                        ),
                      ],
                      const SizedBox(height: 28),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 26,
                          vertical: 28,
                        ),
                        decoration: BoxDecoration(
                          color: ClearzoneColors.forestDarker,
                          borderRadius: BorderRadius.circular(22),
                          border:
                              Border.all(color: ClearzoneColors.forestBorder),
                        ),
                        child: SparkleFramedText(
                          text: l10n.sectorsClosingStatement,
                          fontSize: 15,
                          letterSpacing: 0.5,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 26),
                      _PillarsAndAdvantageSplit(isWide: isWide),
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

class _SectorDiagramPanel extends StatelessWidget {
  const _SectorDiagramPanel({
    required this.sectors,
    required this.selectedIndex,
    required this.onSelect,
  });

  final List<PropertySector> sectors;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: ClearzoneColors.forestDarker,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: ClearzoneColors.forestBorder),
      ),
      child: Column(
        children: [
          Text(
            l10n.selectSectorPrompt,
            style: l10n.displayStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.6,
              color: ClearzoneColors.mint,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 156,
            child: Stack(
              alignment: Alignment.center,
              children: [
                const ClearzoneMark(
                  size: 136,
                  color: ClearzoneColors.mint,
                ),
                Container(
                  width: 34,
                  height: 34,
                  decoration: const BoxDecoration(
                    color: ClearzoneColors.forestDarker,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    sectors[selectedIndex].icon,
                    size: 18,
                    color: ClearzoneColors.emerald,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Column(
            children: [
              for (var i = 0; i < sectors.length; i++) ...[
                _SectorSelectRow(
                  sector: sectors[i],
                  selected: i == selectedIndex,
                  onTap: () => onSelect(i),
                ),
                if (i < sectors.length - 1) const SizedBox(height: 8),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _SectorSelectRow extends StatelessWidget {
  const _SectorSelectRow({
    required this.sector,
    required this.selected,
    required this.onTap,
  });

  final PropertySector sector;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Material(
      color: selected
          ? ClearzoneColors.emerald.withValues(alpha: 0.16)
          : ClearzoneColors.forestSurface.withValues(alpha: 0.55),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected
                  ? ClearzoneColors.emerald
                  : ClearzoneColors.forestBorder,
              width: selected ? 1.4 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: selected
                      ? ClearzoneColors.emerald
                      : ClearzoneColors.mint.withValues(alpha: 0.55),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Icon(
                sector.icon,
                size: 18,
                color: selected
                    ? ClearzoneColors.emerald
                    : ClearzoneColors.textMuted,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  sector.title,
                  style: l10n.bodyStyle(
                    fontSize: 13.5,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                    color: selected
                        ? ClearzoneColors.textWhite
                        : ClearzoneColors.textBody,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: selected
                    ? ClearzoneColors.emerald
                    : ClearzoneColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectorDetailPanel extends StatelessWidget {
  const _SectorDetailPanel({
    required this.sector,
    required this.onRequestConsultation,
  });

  final PropertySector sector;
  final void Function({String? serviceId, String? propertyType})
      onRequestConsultation;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      child: Container(
        key: ValueKey('${sector.id}-${l10n.language.code}'),
        padding: const EdgeInsets.all(26),
        decoration: BoxDecoration(
          color: ClearzoneColors.forestSurface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: ClearzoneColors.forestBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: ClearzoneColors.emerald.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: ClearzoneColors.emerald.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Icon(
                    sector.icon,
                    color: ClearzoneColors.emerald,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    l10n.tailoredProgram,
                    style: l10n.displayStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.4,
                      color: ClearzoneColors.mint,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            AccentBarHeading(
              title: sector.title,
              fontSize: 17.5,
              letterSpacing: 1.1,
              barHeight: 34,
            ),
            const SizedBox(height: 14),
            Text(
              sector.description,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 22),
            Text(
              l10n.keyOperationalFocus,
              style: l10n.displayStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.4,
                color: ClearzoneColors.mint,
              ),
            ),
            const SizedBox(height: 12),
            for (final highlight in sector.highlights) ...[
              EmeraldBulletItem(text: highlight),
              const SizedBox(height: 9),
            ],
            const SizedBox(height: 20),
            Text(
              l10n.recommendedServices,
              style: l10n.displayStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.4,
                color: ClearzoneColors.mint,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final id in sector.recommendedServiceIds)
                  if (ClearzoneLocalizedCatalog.findServiceById(
                    id,
                    l10n.language,
                  )
                      case final service?)
                    ActionChip(
                      avatar: Icon(
                        service.icon,
                        size: 16,
                        color: ClearzoneColors.emerald,
                      ),
                      label: Text(service.title),
                      onPressed: () => onRequestConsultation(
                        serviceId: service.id,
                        propertyType: sector.id,
                      ),
                      backgroundColor: ClearzoneColors.forestDarker,
                      side: const BorderSide(
                        color: ClearzoneColors.forestBorder,
                      ),
                      labelStyle: l10n.bodyStyle(
                        fontSize: 12.5,
                        color: ClearzoneColors.textWhite,
                      ),
                    ),
              ],
            ),
            const SizedBox(height: 26),
            SizedBox(
              width: double.infinity,
              child: EmeraldPrimaryButton(
                label: l10n.requestTailoredProposal,
                icon: Icons.arrow_forward_rounded,
                onPressed: () => onRequestConsultation(
                  serviceId: sector.recommendedServiceIds.first,
                  propertyType: sector.id,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PillarsAndAdvantageSplit extends StatelessWidget {
  const _PillarsAndAdvantageSplit({required this.isWide});
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    final left = Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: ClearzoneColors.forestSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: ClearzoneColors.forestBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AccentBarHeading(
            title: l10n.promiseHeadline,
            subtitle: l10n.promiseTagline,
            fontSize: 16,
          ),
          const SizedBox(height: 16),
          for (final item in l10n.promisePillars) ...[
            EmeraldBulletItem(text: item),
            const SizedBox(height: 9),
          ],
        ],
      ),
    );

    final right = Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: ClearzoneColors.forestSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: ClearzoneColors.forestBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AccentBarHeading(
            title: l10n.whyHeadline,
            subtitle: l10n.whyTagline,
            fontSize: 16,
          ),
          const SizedBox(height: 16),
          for (final item in l10n.whyAdvantages) ...[
            EmeraldBulletItem(text: item),
            const SizedBox(height: 9),
          ],
        ],
      ),
    );

    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: left),
          const SizedBox(width: 18),
          Expanded(child: right),
        ],
      );
    }
    return Column(
      children: [
        left,
        const SizedBox(height: 16),
        right,
      ],
    );
  }
}
