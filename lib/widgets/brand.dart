import 'package:flutter/material.dart';

import '../config.dart';
import '../theme.dart';

/// Bar-chart mark with a gold growth swoosh.
class LogoMark extends StatelessWidget {
  const LogoMark({super.key, this.height = 44});
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: height * 64 / 54, height: height, child: CustomPaint(painter: _LogoPainter()));
  }
}

class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 64, size.height / 54);
    final bars = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.white, Color(0xFF9DB8FF)],
      ).createShader(const Rect.fromLTWH(0, 8, 64, 40));
    const rects = <List<double>>[
      [6, 32, 16],
      [18, 24, 24],
      [30, 16, 32],
      [42, 8, 40],
    ];
    for (final r in rects) {
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(r[0], r[1], 8, r[2]), const Radius.circular(1.5)), bars);
    }
    final goldShader = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFFFE08A), Color(0xFFF4B73A), Color(0xFFC98A0C)],
    ).createShader(const Rect.fromLTWH(0, 0, 64, 54));
    final swoosh = Paint()
      ..shader = goldShader
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(Path()
      ..moveTo(2, 50)
      ..cubicTo(18, 50, 38, 40, 56, 12), swoosh);
    canvas.drawPath(
        Path()
          ..moveTo(50, 9)
          ..lineTo(60, 6)
          ..lineTo(58, 16)
          ..close(),
        Paint()..shader = goldShader);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Logo + firm name + tagline.
class Brand extends StatelessWidget {
  const Brand({super.key, this.onTap, this.compact = false, this.wrapName = false});
  final VoidCallback? onTap;
  final bool compact;
  final bool wrapName;

  static const _taglineColor = Color(0xFFE6E3FF);

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            LogoMark(height: compact ? 34 : 42),
            SizedBox(width: compact ? 8 : 12),
            Flexible(child: compact ? _compactText() : _fullText()),
          ],
        ),
      ),
    );
  }

  /// Phones: the full name and tagline, each on one line, shrunk together to
  /// fit the space beside the menu button instead of being cut off.
  Widget _compactText() {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(SiteConfig.firmName, maxLines: 1, style: serif(15.5, color: Colors.white, height: 1.1)),
          const SizedBox(height: 4),
          Text(SiteConfig.tagline,
              maxLines: 1,
              style: sans(9, color: _taglineColor, weight: FontWeight.w600, style: FontStyle.italic, height: 1.2)),
        ],
      ),
    );
  }

  Widget _fullText() {
    final line = Container(width: 12, height: 1, color: C.gold500);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(SiteConfig.firmName,
            softWrap: wrapName,
            overflow: wrapName ? TextOverflow.visible : TextOverflow.fade,
            style: serif(19, color: Colors.white, height: 1.1)),
        const SizedBox(height: 4),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            line,
            const SizedBox(width: 6),
            Flexible(
              child: Text(SiteConfig.tagline,
                  overflow: TextOverflow.ellipsis,
                  style: sans(11, color: _taglineColor, weight: FontWeight.w600, style: FontStyle.italic, height: 1.2)),
            ),
            const SizedBox(width: 6),
            line,
          ],
        ),
      ],
    );
  }
}
