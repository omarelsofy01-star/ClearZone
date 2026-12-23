import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_language.dart';
import '../../../l10n/clearzone_strings.dart';
import '../theme/clearzone_theme.dart';

/// Compact 3-way segmented language selector for the desktop/web sidebar.
class LanguageSegmentedBar extends StatelessWidget {
  const LanguageSegmentedBar({
    super.key,
    required this.currentLanguage,
    required this.onSelected,
  });

  final AppLanguage currentLanguage;
  final ValueChanged<AppLanguage> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: ClearzoneColors.forestSurface.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: ClearzoneColors.forestBorder),
      ),
      child: Row(
        children: [
          for (final lang in AppLanguage.values)
            Expanded(
              child: GestureDetector(
                onTap: () => onSelected(lang),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  decoration: BoxDecoration(
                    color: currentLanguage == lang
                        ? ClearzoneColors.emerald
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    lang.shortLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: l10n.displayStyle(
                      fontSize: 11.5,
                      fontWeight: currentLanguage == lang
                          ? FontWeight.w700
                          : FontWeight.w500,
                      letterSpacing: 0.2,
                      color: currentLanguage == lang
                          ? ClearzoneColors.deepForest
                          : ClearzoneColors.textBody,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Compact dropdown menu button for the mobile AppBar.
class LanguageMenuButton extends StatelessWidget {
  const LanguageMenuButton({
    super.key,
    required this.currentLanguage,
    required this.onSelected,
  });

  final AppLanguage currentLanguage;
  final ValueChanged<AppLanguage> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return PopupMenuButton<AppLanguage>(
      tooltip: l10n.languageLabel,
      onSelected: onSelected,
      color: ClearzoneColors.forestDarker,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: ClearzoneColors.forestBorder),
      ),
      itemBuilder: (context) => [
        for (final lang in AppLanguage.values)
          PopupMenuItem<AppLanguage>(
            value: lang,
            child: Row(
              children: [
                Icon(
                  currentLanguage == lang
                      ? Icons.check_circle_rounded
                      : Icons.circle_outlined,
                  size: 18,
                  color: currentLanguage == lang
                      ? ClearzoneColors.emerald
                      : ClearzoneColors.textMuted,
                ),
                const SizedBox(width: 10),
                Text(
                  lang.nativeLabel,
                  style: ClearzoneStrings.forLanguage(lang).bodyStyle(
                    fontSize: 14,
                    fontWeight: currentLanguage == lang
                        ? FontWeight.w600
                        : FontWeight.w400,
                    color: ClearzoneColors.textWhite,
                  ),
                ),
              ],
            ),
          ),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: ClearzoneColors.forestSurface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: ClearzoneColors.mint.withValues(alpha: 0.45),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.language_rounded,
              size: 15,
              color: ClearzoneColors.mint,
            ),
            const SizedBox(width: 5),
            Text(
              currentLanguage.shortLabel,
              style: l10n.displayStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: ClearzoneColors.textWhite,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
