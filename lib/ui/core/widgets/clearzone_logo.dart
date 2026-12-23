import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/clearzone_theme.dart';

/// Renders the exact 4-petal Clearzone mark with a negative-space concave star
/// in the center, faithful to pages 1 and 12 of the Clearzone brand deck.
class ClearzoneMark extends StatelessWidget {
  const ClearzoneMark({
    super.key,
    this.size = 40,
    this.color = ClearzoneColors.emerald,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _ClearzoneMarkPainter(color: color),
    );
  }
}

class _ClearzoneMarkPainter extends CustomPainter {
  _ClearzoneMarkPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Draw the top-right petal in normalized 100x100 coordinates, then rotate
    // 90° around (50, 50) for each of the four quadrants.
    final cx = size.width / 2;
    final cy = size.height / 2;
    final scale = size.shortestSide / 100.0;

    final petal = Path()
      ..moveTo(54 * scale, 4 * scale)
      ..lineTo(84 * scale, 18 * scale)
      ..lineTo(96 * scale, 46 * scale)
      ..quadraticBezierTo(
        60 * scale,
        46 * scale,
        54 * scale,
        4 * scale,
      )
      ..close();

    // Actually refine each petal to match the convex outer bevel + concave inner arc
    final smoothPetal = Path()
      ..moveTo(53.5 * scale, 3 * scale)
      ..quadraticBezierTo(70 * scale, 7 * scale, 84 * scale, 16 * scale)
      ..quadraticBezierTo(93 * scale, 30 * scale, 97 * scale, 46.5 * scale)
      ..cubicTo(
        70 * scale,
        46.5 * scale,
        53.5 * scale,
        30 * scale,
        53.5 * scale,
        3 * scale,
      )
      ..close();

    // Keep unused variable out: use smoothPetal cleanly
    petal.reset();

    for (var i = 0; i < 4; i++) {
      canvas.save();
      canvas.translate(cx, cy);
      canvas.rotate(i * 1.5707963267948966); // pi / 2
      canvas.translate(-cx, -cy);
      canvas.drawPath(smoothPetal, paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ClearzoneMarkPainter oldDelegate) =>
      oldDelegate.color != color;
}

class ClearzoneLogoLockup extends StatelessWidget {
  const ClearzoneLogoLockup({
    super.key,
    this.markSize = 34,
    this.fontSize = 24,
    this.markColor = ClearzoneColors.emerald,
    this.textColor = ClearzoneColors.textWhite,
    this.showRegistered = true,
  });

  final double markSize;
  final double fontSize;
  final Color markColor;
  final Color textColor;
  final bool showRegistered;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClearzoneMark(size: markSize, color: markColor),
            SizedBox(width: markSize * 0.34),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Clearzone',
                  style: GoogleFonts.montserrat(
                    fontSize: fontSize,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.4,
                    color: textColor,
                    height: 1.0,
                  ),
                ),
                if (showRegistered)
                  Padding(
                    padding: const EdgeInsets.only(left: 2, top: 0),
                    child: Text(
                      '®',
                      style: GoogleFonts.montserrat(
                        fontSize: fontSize * 0.32,
                        fontWeight: FontWeight.w500,
                        color: textColor.withValues(alpha: 0.85),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
