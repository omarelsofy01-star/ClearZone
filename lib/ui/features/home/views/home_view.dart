import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/clearzone_catalog_repository.dart';
import '../../../../domain/models/service_item.dart';
import '../../../../l10n/clearzone_localized_catalog.dart';
import '../../../../l10n/clearzone_strings.dart';
import '../../../core/theme/clearzone_theme.dart';
import '../../../core/widgets/brand_primitives.dart';
import '../../../core/widgets/clearzone_logo.dart';
import '../../../core/widgets/sparkle_motifs.dart';
import '../../services/views/service_detail_sheet.dart';
import '../../shell/view_models/app_shell_view_model.dart';

class HomeView extends StatelessWidget {
  const HomeView({
    super.key,
    required this.onNavigateTab,
    required this.onRequestService,
  });

  final ValueChanged<AppTab> onNavigateTab;
  final ValueChanged<String?> onRequestService;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    final allServices = ClearzoneLocalizedCatalog.servicesFor(l10n.language);
    final featured = allServices.where((s) => s.isFeaturedBento).toList();
    final advisory = allServices.where((s) => !s.isFeaturedBento).toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 760;
        final horizontalPadding = isWide ? 36.0 : 18.0;

        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            isWide ? 28 : 20,
            horizontalPadding,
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
                  _HeroSection(
                    isWide: isWide,
                    onRequestConsultation: () => onRequestService(null),
                    onContactUs: () => onNavigateTab(AppTab.contact),
                  ),
                  const SizedBox(height: 28),
                  _AboutCard(isWide: isWide),
                  const SizedBox(height: 36),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: AccentBarHeading(
                          title: l10n.whatWeDo,
                          subtitle: l10n.whatWeDoSubtitle,
                          fontSize: 20,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () => onNavigateTab(AppTab.services),
                        icon: const Icon(
                          Icons.arrow_forward_rounded,
                          size: 16,
                          color: ClearzoneColors.mint,
                        ),
                        iconAlignment: IconAlignment.end,
                        label: Text(
                          l10n.allSeven,
                          style: l10n.displayStyle(
                            color: ClearzoneColors.mint,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  if (featured.length >= 4) ...[
                    _ServiceBentoPair(
                      leftService: featured[0],
                      rightService: featured[1],
                      isWide: isWide,
                      imageFirstOnLeft: true,
                      onOpenService: (s) => _openService(context, s),
                    ),
                    const SizedBox(height: 20),
                    _ServiceBentoPair(
                      leftService: featured[2],
                      rightService: featured[3],
                      isWide: isWide,
                      imageFirstOnLeft: false,
                      onOpenService: (s) => _openService(context, s),
                    ),
                  ],
                  const SizedBox(height: 20),
                  _AdvisoryQuickStrip(
                    services: advisory,
                    onOpenService: (s) => _openService(context, s),
                  ),
                  const SizedBox(height: 36),
                  MintSectionBanner(
                    title: l10n.promiseHeadline,
                    subtitle: l10n.promiseTagline,
                  ),
                  const SizedBox(height: 18),
                  _PromisePillarsCard(isWide: isWide),
                  const SizedBox(height: 36),
                  _WhyClearzoneCard(
                    isWide: isWide,
                    onExploreSectors: () => onNavigateTab(AppTab.sectors),
                  ),
                  const SizedBox(height: 28),
                  _RegionalStrip(isWide: isWide),
                  const SizedBox(height: 36),
                  _ClosingCtaCard(
                    onContactUs: () => onNavigateTab(AppTab.contact),
                    onRequestConsultation: () => onRequestService(null),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _openService(BuildContext context, ServiceItem service) {
    showServiceDetailSheet(
      context: context,
      service: service,
      onRequestService: () => onRequestService(service.id),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({
    required this.isWide,
    required this.onRequestConsultation,
    required this.onContactUs,
  });

  final bool isWide;
  final VoidCallback onRequestConsultation;
  final VoidCallback onContactUs;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Container(
      decoration: BoxDecoration(
        color: ClearzoneColors.forestDarker,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: ClearzoneColors.forestBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          PositionedDirectional(
            end: -12,
            top: 0,
            bottom: 0,
            width: isWide ? 290 : 120,
            child: const SparkleGridBackdrop(
              columns: 6,
              rows: 7,
              opacity: 0.24,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isWide ? 44 : 24,
              vertical: isWide ? 48 : 34,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClearzoneLogoLockup(
                  markSize: isWide ? 42 : 34,
                  fontSize: isWide ? 32 : 25,
                ),
                const SizedBox(height: 26),
                SparkleFramedText(
                  text: l10n.tagline,
                  fontSize: isWide ? 22 : 16,
                  letterSpacing: isWide ? 6.0 : 4.0,
                  textAlign: TextAlign.start,
                ),
                const SizedBox(height: 18),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: Text(
                    l10n.heroDescription,
                    style: l10n.bodyStyle(
                      fontSize: isWide ? 16 : 14.5,
                      height: 1.6,
                      color: ClearzoneColors.textBody,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    for (final country
                        in ClearzoneCatalogRepository.supportedCountries)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: ClearzoneColors.forestSurface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color:
                                ClearzoneColors.mint.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const ClearzoneSparkle(
                              size: 10,
                              color: ClearzoneColors.emerald,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              l10n.countryName(country),
                              style: l10n.displayStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w500,
                                color: ClearzoneColors.mint,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 28),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    EmeraldPrimaryButton(
                      label: l10n.requestConsultation,
                      icon: Icons.calendar_today_outlined,
                      onPressed: onRequestConsultation,
                    ),
                    PillOutlineButton(
                      label: l10n.contactUsToday,
                      icon: Icons.arrow_outward_rounded,
                      onPressed: onContactUs,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AboutCard extends StatelessWidget {
  const _AboutCard({required this.isWide});
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Container(
      padding: EdgeInsets.all(isWide ? 34 : 24),
      decoration: BoxDecoration(
        color: ClearzoneColors.forestSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: ClearzoneColors.forestBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const ClearzoneSparkle(size: 32, color: ClearzoneColors.mint),
          const SizedBox(height: 14),
          Text(
            l10n.aboutHeadline,
            style: l10n.displayStyle(
              fontSize: isWide ? 24 : 20,
              fontWeight: FontWeight.w500,
              letterSpacing: 3.0,
              color: ClearzoneColors.textWhite,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.aboutSubheading,
            textAlign: TextAlign.center,
            style: l10n.displayStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: ClearzoneColors.mint,
            ),
          ),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 740),
            child: Column(
              children: [
                Text(
                  l10n.aboutBody1,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.aboutBody2,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.aboutBody3,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceBentoPair extends StatelessWidget {
  const _ServiceBentoPair({
    required this.leftService,
    required this.rightService,
    required this.isWide,
    required this.imageFirstOnLeft,
    required this.onOpenService,
  });

  final ServiceItem leftService;
  final ServiceItem rightService;
  final bool isWide;
  final bool imageFirstOnLeft;
  final ValueChanged<ServiceItem> onOpenService;

  @override
  Widget build(BuildContext context) {
    if (!isWide) {
      return Column(
        children: [
          _MobileServicePhotoCard(
            service: leftService,
            onTap: () => onOpenService(leftService),
          ),
          const SizedBox(height: 14),
          _MobileServicePhotoCard(
            service: rightService,
            onTap: () => onOpenService(rightService),
          ),
        ],
      );
    }

    return Stack(
      alignment: Alignment.center,
      children: [
        Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _BentoImageTile(
                    service: imageFirstOnLeft ? leftService : rightService,
                    borderRadius: const BorderRadiusDirectional.only(
                      topStart: Radius.circular(24),
                      bottomEnd: Radius.circular(48),
                      topEnd: Radius.circular(14),
                      bottomStart: Radius.circular(14),
                    ),
                    onTap: () => onOpenService(
                      imageFirstOnLeft ? leftService : rightService,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _BentoTextTile(
                    service: rightService,
                    borderRadius: const BorderRadiusDirectional.only(
                      topEnd: Radius.circular(24),
                      bottomStart: Radius.circular(48),
                      topStart: Radius.circular(14),
                      bottomEnd: Radius.circular(14),
                    ),
                    onTap: () => onOpenService(rightService),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _BentoTextTile(
                    service: leftService,
                    borderRadius: const BorderRadiusDirectional.only(
                      bottomStart: Radius.circular(24),
                      topEnd: Radius.circular(48),
                      topStart: Radius.circular(14),
                      bottomEnd: Radius.circular(14),
                    ),
                    onTap: () => onOpenService(leftService),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _BentoImageTile(
                    service: imageFirstOnLeft ? rightService : leftService,
                    borderRadius: const BorderRadiusDirectional.only(
                      bottomEnd: Radius.circular(24),
                      topStart: Radius.circular(48),
                      topEnd: Radius.circular(14),
                      bottomStart: Radius.circular(14),
                    ),
                    onTap: () => onOpenService(
                      imageFirstOnLeft ? rightService : leftService,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        IgnorePointer(
          child: Container(
            width: 58,
            height: 58,
            decoration: const BoxDecoration(
              color: ClearzoneColors.deepForest,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const ClearzoneSparkle(
              size: 46,
              color: ClearzoneColors.mint,
            ),
          ),
        ),
      ],
    );
  }
}

class _BentoImageTile extends StatelessWidget {
  const _BentoImageTile({
    required this.service,
    required this.borderRadius,
    required this.onTap,
  });

  final ServiceItem service;
  final BorderRadiusGeometry borderRadius;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: borderRadius,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 220,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (service.imageAsset != null)
                Image.asset(service.imageAsset!, fit: BoxFit.cover),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      ClearzoneColors.forestDarker.withValues(alpha: 0.45),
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

class _BentoTextTile extends StatelessWidget {
  const _BentoTextTile({
    required this.service,
    required this.borderRadius,
    required this.onTap,
  });

  final ServiceItem service;
  final BorderRadiusGeometry borderRadius;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Material(
      color: ClearzoneColors.forestDarker,
      borderRadius: borderRadius,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 220,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            border: Border.all(color: ClearzoneColors.forestBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                l10n.maybeUpper(service.title),
                style: l10n.displayStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 2.2,
                  color: ClearzoneColors.textWhite,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                service.summary,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: l10n.bodyStyle(
                  fontSize: 13.5,
                  height: 1.55,
                  color: ClearzoneColors.textBody,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.exploreScope,
                    style: l10n.displayStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: ClearzoneColors.mint,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    size: 14,
                    color: ClearzoneColors.mint,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileServicePhotoCard extends StatelessWidget {
  const _MobileServicePhotoCard({
    required this.service,
    required this.onTap,
  });

  final ServiceItem service;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Material(
      color: ClearzoneColors.forestDarker,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: ClearzoneColors.forestBorder),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (service.imageAsset != null)
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.asset(service.imageAsset!, fit: BoxFit.cover),
                ),
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.maybeUpper(service.title),
                      style: l10n.displayStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1.6,
                        color: ClearzoneColors.textWhite,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      service.summary,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          l10n.viewDeliverables,
                          style: l10n.displayStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: ClearzoneColors.mint,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.arrow_forward_rounded,
                          size: 14,
                          color: ClearzoneColors.mint,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AdvisoryQuickStrip extends StatelessWidget {
  const _AdvisoryQuickStrip({
    required this.services,
    required this.onOpenService,
  });

  final List<ServiceItem> services;
  final ValueChanged<ServiceItem> onOpenService;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: ClearzoneColors.forestDarker,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: ClearzoneColors.forestBorder),
      ),
      child: Stack(
        children: [
          const PositionedDirectional(
            end: -6,
            top: 0,
            bottom: 0,
            width: 110,
            child: SparkleGridBackdrop(
              columns: 4,
              rows: 6,
              opacity: 0.22,
            ),
          ),
          Column(
            children: [
              for (var i = 0; i < services.length; i++) ...[
                InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => onOpenService(services[i]),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: AccentBarHeading(
                      title: services[i].title,
                      subtitle: services[i].summary,
                      fontSize: 14.5,
                      letterSpacing: 1.8,
                      barHeight: 28,
                    ),
                  ),
                ),
                if (i < services.length - 1)
                  const Divider(
                    height: 12,
                    color: ClearzoneColors.forestBorder,
                  ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _PromisePillarsCard extends StatelessWidget {
  const _PromisePillarsCard({required this.isWide});
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Container(
      padding: EdgeInsets.all(isWide ? 32 : 22),
      decoration: BoxDecoration(
        color: ClearzoneColors.forestSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: ClearzoneColors.forestBorder),
      ),
      child: Stack(
        children: [
          const PositionedDirectional(
            end: -8,
            top: 0,
            bottom: 0,
            width: 130,
            child: SparkleGridBackdrop(
              columns: 4,
              rows: 6,
              opacity: 0.18,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AccentBarHeading(
                title: l10n.promiseStatement,
                fontSize: 15.5,
                letterSpacing: 1.6,
                barHeight: 38,
              ),
              const SizedBox(height: 22),
              Wrap(
                spacing: 26,
                runSpacing: 14,
                children: [
                  for (final pillar in l10n.promisePillars)
                    SizedBox(
                      width: isWide ? 240 : double.infinity,
                      child: EmeraldBulletItem(
                        text: pillar,
                        textColor: ClearzoneColors.textWhite,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              AccentBarHeading(
                title: l10n.promiseClosing,
                fontSize: 14,
                letterSpacing: 1.4,
                barHeight: 36,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WhyClearzoneCard extends StatelessWidget {
  const _WhyClearzoneCard({
    required this.isWide,
    required this.onExploreSectors,
  });

  final bool isWide;
  final VoidCallback onExploreSectors;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Container(
      padding: EdgeInsets.all(isWide ? 34 : 22),
      decoration: BoxDecoration(
        color: ClearzoneColors.forestDarker,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: ClearzoneColors.forestBorder),
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            end: -10,
            top: 0,
            bottom: 0,
            width: isWide ? 210 : 90,
            child: const SparkleGridBackdrop(
              columns: 5,
              rows: 7,
              opacity: 0.25,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${l10n.whyHeadline}  •  ${l10n.maybeUpper(l10n.whyTagline)}',
                style: l10n.displayStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.6,
                  color: ClearzoneColors.mint,
                ),
              ),
              const SizedBox(height: 12),
              AccentBarHeading(
                title: l10n.whyStatement,
                fontSize: 15.5,
                letterSpacing: 1.5,
                barHeight: 40,
              ),
              const SizedBox(height: 20),
              for (final adv in l10n.whyAdvantages) ...[
                EmeraldBulletItem(text: adv),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 18),
              PillOutlineButton(
                label: l10n.explorePropertySectors,
                icon: Icons.hub_outlined,
                onPressed: onExploreSectors,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RegionalStrip extends StatelessWidget {
  const _RegionalStrip({required this.isWide});
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    final regions = ClearzoneLocalizedCatalog.regionsFor(l10n.language);
    final cards = [
      for (final region in regions)
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: ClearzoneColors.forestSurface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: ClearzoneColors.forestBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.maybeUpper(l10n.countryName(region.country)),
                      style: l10n.displayStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.8,
                        color: ClearzoneColors.textWhite,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: ClearzoneColors.emerald.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      region.badgeText,
                      style: l10n.displayStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.9,
                        color: ClearzoneColors.emerald,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                region.role,
                style: l10n.bodyStyle(
                  fontSize: 13,
                  color: ClearzoneColors.mint,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                region.coverageCities,
                style: l10n.bodyStyle(
                  fontSize: 12.5,
                  color: ClearzoneColors.textMuted,
                ),
              ),
            ],
          ),
        ),
    ];

    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < cards.length; i++) ...[
            Expanded(child: cards[i]),
            if (i < cards.length - 1) const SizedBox(width: 14),
          ],
        ],
      );
    }

    return Column(
      children: [
        for (var i = 0; i < cards.length; i++) ...[
          cards[i],
          if (i < cards.length - 1) const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _ClosingCtaCard extends StatelessWidget {
  const _ClosingCtaCard({
    required this.onContactUs,
    required this.onRequestConsultation,
  });

  final VoidCallback onContactUs;
  final VoidCallback onRequestConsultation;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 38),
      decoration: BoxDecoration(
        color: ClearzoneColors.forestDarker,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: ClearzoneColors.emerald.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        children: [
          SparkleFramedText(
            text: l10n.ctaHeadline,
            fontSize: 18,
            letterSpacing: 1.0,
            fontWeight: FontWeight.w500,
            sparkleColor: ClearzoneColors.mint,
          ),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Text(
              l10n.ctaBody,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 14,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              PillOutlineButton(
                label: l10n.contactUsToday,
                onPressed: onContactUs,
              ),
              EmeraldPrimaryButton(
                label: l10n.requestConsultation,
                onPressed: onRequestConsultation,
              ),
            ],
          ),
          const SizedBox(height: 28),
          const Divider(color: ClearzoneColors.forestBorder),
          const SizedBox(height: 18),
          Text(
            '${l10n.maybeUpper(l10n.brandDisplayName)} – ${l10n.tagline}',
            textAlign: TextAlign.center,
            style: l10n.displayStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.8,
              color: ClearzoneColors.textWhite,
            ),
          ),
          const SizedBox(height: 4),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Text(
              '${ClearzoneCatalogRepository.email}  |  ${ClearzoneCatalogRepository.phone}',
              textAlign: TextAlign.center,
              style: l10n.bodyStyle(
                fontSize: 12.5,
                color: ClearzoneColors.mint,
                letterSpacing: 0.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
