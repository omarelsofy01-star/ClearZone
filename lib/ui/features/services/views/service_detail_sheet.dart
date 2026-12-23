import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/service_item.dart';
import '../../../../l10n/clearzone_strings.dart';
import '../../../core/theme/clearzone_theme.dart';
import '../../../core/widgets/brand_primitives.dart';

Future<void> showServiceDetailSheet({
  required BuildContext context,
  required ServiceItem service,
  required VoidCallback onRequestService,
}) {
  final isWide = MediaQuery.sizeOf(context).width >= 720;
  if (isWide) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        backgroundColor: ClearzoneColors.deepForest,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: ClearzoneColors.forestBorder),
        ),
        insetPadding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640, maxHeight: 760),
          child: _ServiceDetailContent(
            service: service,
            onRequestService: () {
              Navigator.of(dialogContext).pop();
              onRequestService();
            },
            onClose: () => Navigator.of(dialogContext).pop(),
          ),
        ),
      ),
    );
  }

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: ClearzoneColors.deepForest,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (sheetContext) => DraggableScrollableSheet(
      initialChildSize: 0.86,
      minChildSize: 0.5,
      maxChildSize: 0.94,
      expand: false,
      builder: (_, scrollController) => _ServiceDetailContent(
        service: service,
        scrollController: scrollController,
        onRequestService: () {
          Navigator.of(sheetContext).pop();
          onRequestService();
        },
        onClose: () => Navigator.of(sheetContext).pop(),
      ),
    ),
  );
}

class _ServiceDetailContent extends StatelessWidget {
  const _ServiceDetailContent({
    required this.service,
    required this.onRequestService,
    required this.onClose,
    this.scrollController,
  });

  final ServiceItem service;
  final VoidCallback onRequestService;
  final VoidCallback onClose;
  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(22, 16, 12, 8),
          child: Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: ClearzoneColors.mint.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: ClearzoneColors.mint.withValues(alpha: 0.4),
                  ),
                ),
                child: Text(
                  l10n.maybeUpper(l10n.categoryLabel(service.category)),
                  style: l10n.displayStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.1,
                    color: ClearzoneColors.mint,
                  ),
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: onClose,
                icon: const Icon(
                  Icons.close_rounded,
                  color: ClearzoneColors.textMuted,
                ),
              ),
            ],
          ),
        ),
        Flexible(
          child: SingleChildScrollView(
            controller: scrollController,
            padding: const EdgeInsets.fromLTRB(22, 4, 22, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (service.imageAsset != null) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Image.asset(
                        service.imageAsset!,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ] else ...[
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: ClearzoneColors.emerald.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: ClearzoneColors.emerald.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Icon(
                      service.icon,
                      color: ClearzoneColors.emerald,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                AccentBarHeading(
                  title: service.title,
                  subtitle: service.slaLabel,
                  fontSize: 19,
                  letterSpacing: 1.6,
                  barHeight: 28,
                ),
                const SizedBox(height: 16),
                Text(
                  service.fullDescription,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 22),
                Text(
                  l10n.scopeAndDeliverables,
                  style: l10n.displayStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.5,
                    color: ClearzoneColors.mint,
                  ),
                ),
                const SizedBox(height: 12),
                for (final item in service.deliverables) ...[
                  EmeraldBulletItem(text: item),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 16),
                Text(
                  l10n.idealForLabel,
                  style: l10n.displayStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.5,
                    color: ClearzoneColors.mint,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final property in service.idealFor)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: ClearzoneColors.forestSurface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: ClearzoneColors.forestBorder,
                          ),
                        ),
                        child: Text(
                          property,
                          style: l10n.bodyStyle(
                            fontSize: 12.5,
                            color: ClearzoneColors.textWhite,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(22, 14, 22, 20),
          decoration: const BoxDecoration(
            color: ClearzoneColors.forestDarker,
            border: Border(
              top: BorderSide(color: ClearzoneColors.forestBorder),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: EmeraldPrimaryButton(
                  label: l10n.requestThisService,
                  icon: Icons.arrow_forward_rounded,
                  onPressed: onRequestService,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
