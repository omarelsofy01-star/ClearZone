import 'package:material_ui/material_ui.dart';

import '../../../l10n/clearzone_strings.dart';
import '../theme/clearzone_theme.dart';

/// Concave 4-point sparkle motif used across the Clearzone brand deck.
class ClearzoneSparkle extends StatelessWidget {
  const ClearzoneSparkle({
    super.key,
    this.size = 24,
    this.color = ClearzoneColors.mint,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _SparklePainter(color: color),
    );
  }
}

class _SparklePainter extends CustomPainter {
  _SparklePainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_buildSparklePath(Offset(size.width / 2, size.height / 2), size.shortestSide / 2), paint);
  }

  @override
  bool shouldRepaint(covariant _SparklePainter oldDelegate) =>
      oldDelegate.color != color;
}

Path _buildSparklePath(Offset center, double radius) {
  final inner = radius * 0.16;
  return Path()
    ..moveTo(center.dx, center.dy - radius)
    ..quadraticBezierTo(
      center.dx + inner,
      center.dy - inner,
      center.dx + radius,
      center.dy,
    )
    ..quadraticBezierTo(
      center.dx + inner,
      center.dy + inner,
      center.dx,
      center.dy + radius,
    )
    ..quadraticBezierTo(
      center.dx - inner,
      center.dy + inner,
      center.dx - radius,
      center.dy,
    )
    ..quadraticBezierTo(
      center.dx - inner,
      center.dy - inner,
      center.dx,
      center.dy - radius,
    )
    ..close();
}

/// Signature halftone column of expanding 4-point mint stars (PDF pages 7, 9, 15).
class SparkleGridBackdrop extends StatelessWidget {
  const SparkleGridBackdrop({
    super.key,
    this.columns = 6,
    this.rows = 8,
    this.color = ClearzoneColors.mint,
    this.opacity = 0.38,
  });

  final int columns;
  final int rows;
  final Color color;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _SparkleGridPainter(
        columns: columns,
        rows: rows,
        color: color.withValues(alpha: opacity),
      ),
    );
  }
}

class _SparkleGridPainter extends CustomPainter {
  _SparkleGridPainter({
    required this.columns,
    required this.rows,
    required this.color,
  });

  final int columns;
  final int rows;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (columns <= 0 || rows <= 0) return;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final cellW = size.width / columns;
    final cellH = size.height / rows;
    final maxR = (cellW < cellH ? cellW : cellH) * 0.44;

    for (var col = 0; col < columns; col++) {
      final t = columns == 1 ? 1.0 : (col + 0.35) / columns;
      final r = maxR * (0.14 + 0.86 * (t * t));
      for (var row = 0; row < rows; row++) {
        final cx = (col + 0.5) * cellW;
        final cy = (row + 0.5) * cellH;
        canvas.drawPath(_buildSparklePath(Offset(cx, cy), r), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _SparkleGridPainter oldDelegate) =>
      oldDelegate.columns != columns ||
      oldDelegate.rows != rows ||
      oldDelegate.color != color;
}

/// Framed tagline matching "CLEAR AS CRYSTAL" (PDF page 2) and CTA headline (page 16).
class SparkleFramedText extends StatelessWidget {
  const SparkleFramedText({
    super.key,
    required this.text,
    this.fontSize = 18,
    this.letterSpacing = 5.5,
    this.color = ClearzoneColors.textWhite,
    this.sparkleColor = ClearzoneColors.mint,
    this.fontWeight = FontWeight.w400,
    this.textAlign = TextAlign.center,
  });

  final String text;
  final double fontSize;
  final double letterSpacing;
  final Color color;
  final Color sparkleColor;
  final FontWeight fontWeight;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    final l10n = ClearzoneStrings.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(top: 14, end: 6),
          child: ClearzoneSparkle(size: fontSize * 0.85, color: sparkleColor),
        ),
        Flexible(
          child: Text(
            text,
            textAlign: textAlign,
            style: l10n.displayStyle(
              fontSize: fontSize,
              fontWeight: fontWeight,
              letterSpacing: letterSpacing,
              color: color,
              height: 1.25,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 14, start: 6),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              ClearzoneSparkle(size: fontSize * 0.95, color: sparkleColor),
              PositionedDirectional(
                top: -fontSize * 0.55,
                start: -fontSize * 0.55,
                child: ClearzoneSparkle(
                  size: fontSize * 0.52,
                  color: sparkleColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
