import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../l10n/clearzone_strings.dart';
import '../../../core/theme/clearzone_theme.dart';
import '../../../core/widgets/clearzone_logo.dart';
import '../../../core/widgets/sparkle_motifs.dart';

class SplashView extends StatefulWidget {
  const SplashView({
    super.key,
    required this.onComplete,
  });

  final VoidCallback onComplete;

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoFade;
  late final Animation<double> _logoScale;
  late final Animation<double> _taglineFade;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1150),
    );
    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOutCubic),
    );
    _logoScale = Tween<double>(begin: 0.88, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.65, curve: Curves.easeOutBack),
      ),
    );
    _taglineFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
    );

    _controller.forward();
    _timer = Timer(const Duration(milliseconds: 1850), widget.onComplete);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onComplete,
      child: Scaffold(
        backgroundColor: ClearzoneColors.deepForest,
        body: Stack(
          children: [
            const PositionedDirectional(
              end: -20,
              top: 0,
              bottom: 0,
              width: 190,
              child: SparkleGridBackdrop(
                columns: 5,
                rows: 10,
                opacity: 0.12,
              ),
            ),
            Positioned(
              bottom: -26,
              left: 0,
              right: 0,
              child: Center(
                child: ClearzoneSparkle(
                  size: 64,
                  color: ClearzoneColors.emerald.withValues(alpha: 0.35),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FadeTransition(
                      opacity: _logoFade,
                      child: ScaleTransition(
                        scale: _logoScale,
                        child: const ClearzoneLogoLockup(
                          markSize: 52,
                          fontSize: 38,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    FadeTransition(
                      opacity: _taglineFade,
                      child: SparkleFramedText(
                        text: l10n.tagline,
                        fontSize: 15,
                        letterSpacing: 4.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    FadeTransition(
                      opacity: _taglineFade,
                      child: Text(
                        l10n.regionsSummary,
                        style: l10n.displayStyle(
                          fontSize: 11.5,
                          letterSpacing: 2.2,
                          color: ClearzoneColors.textMuted,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
