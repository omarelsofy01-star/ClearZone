import 'package:material_ui/material_ui.dart';

import '../../../l10n/clearzone_strings.dart';
import '../theme/clearzone_theme.dart';
import 'sparkle_motifs.dart';

/// Signature vertical emerald bar + wide-tracked heading (PDF pages 7, 9, 15).
class AccentBarHeading extends StatelessWidget {
  const AccentBarHeading({
    super.key,
    required this.title,
    this.subtitle,
    this.fontSize = 18,
    this.letterSpacing = 2.6,
    this.barHeight = 32,
  });

  final String title;
  final String? subtitle;
  final double fontSize;
  final double letterSpacing;
  final double barHeight;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 4,
          height: subtitle == null ? barHeight : barHeight + 14,
          margin: const EdgeInsetsDirectional.only(top: 2, end: 14),
          decoration: BoxDecoration(
            color: ClearzoneColors.emerald,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.maybeUpper(title),
                style: l10n.displayStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.w500,
                  letterSpacing: letterSpacing,
                  color: ClearzoneColors.textWhite,
                  height: 1.25,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 6),
                Text(
                  subtitle!,
                  style: l10n.bodyStyle(
                    fontSize: 13.5,
                    color: ClearzoneColors.textBody,
                    height: 1.5,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Outlined pill button directly mirroring PDF page 17.
class PillOutlineButton extends StatelessWidget {
  const PillOutlineButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.foregroundColor = ClearzoneColors.textWhite,
    this.borderColor = ClearzoneColors.emerald,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final Color foregroundColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: foregroundColor,
        side: BorderSide(color: borderColor, width: 1.3),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        textStyle: l10n.displayStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.4,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 17),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class EmeraldPrimaryButton extends StatelessWidget {
  const EmeraldPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: ClearzoneColors.emerald,
        foregroundColor: ClearzoneColors.deepForest,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        textStyle: l10n.displayStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.4,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

/// High-contrast soft-mint feature banner inspired by PDF pages 4, 8, 11, 14, 16.
class MintSectionBanner extends StatelessWidget {
  const MintSectionBanner({
    super.key,
    required this.title,
    required this.subtitle,
    this.footer,
    this.padding = const EdgeInsets.symmetric(horizontal: 28, vertical: 34),
  });

  final String title;
  final String subtitle;
  final Widget? footer;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: ClearzoneColors.mint,
        borderRadius: BorderRadius.circular(24),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            top: -18,
            left: 0,
            right: 0,
            child: Center(
              child: ClearzoneSparkle(
                size: 40,
                color: ClearzoneColors.emerald.withValues(alpha: 0.85),
              ),
            ),
          ),
          Positioned(
            bottom: -18,
            left: 0,
            right: 0,
            child: Center(
              child: ClearzoneSparkle(
                size: 40,
                color: ClearzoneColors.emerald.withValues(alpha: 0.85),
              ),
            ),
          ),
          Padding(
            padding: padding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 8),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: l10n.displayStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.8,
                    color: ClearzoneColors.textOnMint,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: l10n.bodyStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                    color: ClearzoneColors.textOnMintMuted,
                    height: 1.5,
                  ),
                ),
                if (footer != null) ...[
                  const SizedBox(height: 20),
                  footer!,
                ],
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Emerald bullet point item matching PDF pages 9 & 15.
class EmeraldBulletItem extends StatelessWidget {
  const EmeraldBulletItem({
    super.key,
    required this.text,
    this.textColor = ClearzoneColors.textBody,
  });

  final String text;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 8,
          height: 8,
          margin: const EdgeInsetsDirectional.only(top: 7, end: 12),
          decoration: const BoxDecoration(
            color: ClearzoneColors.emerald,
            shape: BoxShape.circle,
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: l10n.bodyStyle(
              fontSize: 14,
              color: textColor,
              height: 1.45,
            ),
          ),
        ),
      ],
    );
  }
}
