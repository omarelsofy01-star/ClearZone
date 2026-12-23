import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../data/repositories/clearzone_catalog_repository.dart';
import '../../../../l10n/clearzone_localized_catalog.dart';
import '../../../../l10n/clearzone_strings.dart';
import '../../../core/theme/clearzone_theme.dart';
import '../../../core/widgets/brand_primitives.dart';
import '../../../core/widgets/clearzone_logo.dart';
import '../../../core/widgets/sparkle_motifs.dart';

class ContactView extends StatelessWidget {
  const ContactView({
    super.key,
    required this.onRequestConsultation,
  });

  final VoidCallback onRequestConsultation;

  Future<void> _launch(
    BuildContext context,
    Uri uri,
    String fallbackCopy,
  ) async {
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        await _copy(context, fallbackCopy);
      }
    } catch (_) {
      if (context.mounted) {
        await _copy(context, fallbackCopy);
      }
    }
  }

  Future<void> _copy(BuildContext context, String value) async {
    final l10n = ClearzoneStrings.of(context);
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.copiedMessage(value))),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    final regions = ClearzoneLocalizedCatalog.regionsFor(l10n.language);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 780;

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
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: isWide ? 42 : 24,
                      vertical: isWide ? 42 : 30,
                    ),
                    decoration: BoxDecoration(
                      color: ClearzoneColors.forestDarker,
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(color: ClearzoneColors.forestBorder),
                    ),
                    child: Stack(
                      children: [
                        PositionedDirectional(
                          end: -12,
                          top: 0,
                          bottom: 0,
                          width: isWide ? 240 : 100,
                          child: const SparkleGridBackdrop(
                            columns: 5,
                            rows: 6,
                            opacity: 0.22,
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const ClearzoneLogoLockup(
                              markSize: 34,
                              fontSize: 24,
                            ),
                            const SizedBox(height: 18),
                            SparkleFramedText(
                              text: l10n.ctaHeadline,
                              fontSize: 18,
                              letterSpacing: 1.0,
                              fontWeight: FontWeight.w500,
                              textAlign: TextAlign.start,
                            ),
                            const SizedBox(height: 14),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 600),
                              child: Text(
                                l10n.ctaBody,
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ),
                            const SizedBox(height: 22),
                            EmeraldPrimaryButton(
                              label: l10n.requestConsultation,
                              icon: Icons.assignment_outlined,
                              onPressed: onRequestConsultation,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (isWide)
                    Row(
                      children: [
                        Expanded(
                          child: _ContactActionCard(
                            icon: Icons.mail_outline_rounded,
                            label: l10n.emailUsLabel,
                            value: ClearzoneCatalogRepository.email,
                            actionLabel: l10n.sendEmail,
                            onPrimaryTap: () => _launch(
                              context,
                              Uri(
                                scheme: 'mailto',
                                path: ClearzoneCatalogRepository.emailLaunch,
                                queryParameters: const {
                                  'subject':
                                      'Clearzone Facility Management Inquiry',
                                },
                              ),
                              ClearzoneCatalogRepository.emailLaunch,
                            ),
                            onCopyTap: () => _copy(
                              context,
                              ClearzoneCatalogRepository.emailLaunch,
                            ),
                          ),
                        ),
                        const SizedBox(width: 18),
                        Expanded(
                          child: _ContactActionCard(
                            icon: Icons.phone_outlined,
                            label: l10n.callUsLabel,
                            value: ClearzoneCatalogRepository.phone,
                            actionLabel: l10n.callNow,
                            onPrimaryTap: () => _launch(
                              context,
                              Uri(
                                scheme: 'tel',
                                path: ClearzoneCatalogRepository.phone,
                              ),
                              ClearzoneCatalogRepository.phone,
                            ),
                            onCopyTap: () => _copy(
                              context,
                              ClearzoneCatalogRepository.phone,
                            ),
                          ),
                        ),
                      ],
                    )
                  else ...[
                    _ContactActionCard(
                      icon: Icons.mail_outline_rounded,
                      label: l10n.emailUsLabel,
                      value: ClearzoneCatalogRepository.email,
                      actionLabel: l10n.sendEmail,
                      onPrimaryTap: () => _launch(
                        context,
                        Uri(
                          scheme: 'mailto',
                          path: ClearzoneCatalogRepository.emailLaunch,
                          queryParameters: const {
                            'subject': 'Clearzone Facility Management Inquiry',
                          },
                        ),
                        ClearzoneCatalogRepository.emailLaunch,
                      ),
                      onCopyTap: () => _copy(
                        context,
                        ClearzoneCatalogRepository.emailLaunch,
                      ),
                    ),
                    const SizedBox(height: 14),
                    _ContactActionCard(
                      icon: Icons.phone_outlined,
                      label: l10n.callUsLabel,
                      value: ClearzoneCatalogRepository.phone,
                      actionLabel: l10n.callNow,
                      onPrimaryTap: () => _launch(
                        context,
                        Uri(
                          scheme: 'tel',
                          path: ClearzoneCatalogRepository.phone,
                        ),
                        ClearzoneCatalogRepository.phone,
                      ),
                      onCopyTap: () => _copy(
                        context,
                        ClearzoneCatalogRepository.phone,
                      ),
                    ),
                  ],
                  const SizedBox(height: 30),
                  AccentBarHeading(
                    title: l10n.regionalCoverageTitle,
                    subtitle: l10n.regionalCoverageSubtitle,
                    fontSize: 18,
                  ),
                  const SizedBox(height: 16),
                  for (final region in regions) ...[
                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: ClearzoneColors.forestSurface,
                        borderRadius: BorderRadius.circular(20),
                        border:
                            Border.all(color: ClearzoneColors.forestBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const ClearzoneSparkle(
                                size: 16,
                                color: ClearzoneColors.emerald,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                l10n.maybeUpper(
                                  l10n.countryName(region.country),
                                ),
                                style: l10n.displayStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 2.0,
                                  color: ClearzoneColors.textWhite,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: ClearzoneColors.mint
                                      .withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  region.badgeText,
                                  style: l10n.displayStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.9,
                                    color: ClearzoneColors.mint,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            region.role,
                            style: l10n.bodyStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: ClearzoneColors.mint,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            region.description,
                            style: Theme.of(context).textTheme.bodyMedium,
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
                    const SizedBox(height: 14),
                  ],
                  const SizedBox(height: 16),
                  Center(
                    child: Column(
                      children: [
                        Text(
                          '${l10n.maybeUpper(l10n.brandDisplayName)} – ${l10n.tagline}',
                          textAlign: TextAlign.center,
                          style: l10n.displayStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 2.0,
                            color: ClearzoneColors.textWhite,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.subTagline,
                          textAlign: TextAlign.center,
                          style: l10n.displayStyle(
                            fontSize: 11,
                            letterSpacing: 1.4,
                            color: ClearzoneColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ContactActionCard extends StatelessWidget {
  const _ContactActionCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.actionLabel,
    required this.onPrimaryTap,
    required this.onCopyTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final String actionLabel;
  final VoidCallback onPrimaryTap;
  final VoidCallback onCopyTap;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: ClearzoneColors.forestSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: ClearzoneColors.forestBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: ClearzoneColors.emerald.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: ClearzoneColors.emerald),
              ),
              const Spacer(),
              IconButton(
                onPressed: onCopyTap,
                tooltip: l10n.copyTooltip,
                icon: const Icon(
                  Icons.copy_rounded,
                  size: 19,
                  color: ClearzoneColors.mint,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            label,
            style: l10n.displayStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.4,
              color: ClearzoneColors.mint,
            ),
          ),
          const SizedBox(height: 6),
          Directionality(
            textDirection: TextDirection.ltr,
            child: SelectableText(
              value,
              style: l10n.displayStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: ClearzoneColors.textWhite,
              ),
            ),
          ),
          const SizedBox(height: 16),
          PillOutlineButton(
            label: actionLabel,
            onPressed: onPrimaryTap,
          ),
        ],
      ),
    );
  }
}
