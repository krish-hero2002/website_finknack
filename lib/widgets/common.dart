import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../theme.dart';

/// Full-width band with centred, max-width content and side gutters.
class Band extends StatelessWidget {
  const Band({super.key, required this.child, this.decoration, this.top = 64, this.bottom = 64});
  final Widget child;
  final Decoration? decoration;
  final double top;
  final double bottom;

  @override
  Widget build(BuildContext context) {
    final g = gutterFor(screenWidth(context));
    return Container(
      decoration: decoration,
      padding: EdgeInsets.fromLTRB(g, top, g, bottom),
      alignment: Alignment.topCenter,
      child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: kMaxContent), child: child),
    );
  }
}

/// Soft lavender band background used between dark sections.
const BoxDecoration kSoftBand = BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFEFEAFD), C.bg, Color(0xFFE9F6F4)],
    stops: [0.0, 0.5, 1.0],
  ),
);

class GradientText extends StatelessWidget {
  const GradientText(this.text, {super.key, required this.style, this.gradient = kGoldGradient, this.textAlign});
  final String text;
  final TextStyle style;
  final Gradient gradient;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => gradient.createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
      child: Text(text, style: style.copyWith(color: Colors.white), textAlign: textAlign),
    );
  }
}

/// Centred serif heading with gold lines on both sides ("Our Services").
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.subtitle});
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    final lineW = w < 600 ? 28.0 : 150.0;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: lineW,
              height: 2,
              decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0x00F4B73A), C.gold500])),
            ),
            const SizedBox(width: 18),
            Flexible(
              child: Text(title, textAlign: TextAlign.center, style: serif(w < 600 ? 28 : (w < 1000 ? 36 : 44))),
            ),
            const SizedBox(width: 18),
            Container(
              width: lineW,
              height: 2,
              decoration: const BoxDecoration(gradient: LinearGradient(colors: [C.gold500, Color(0x00F4B73A)])),
            ),
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Text(subtitle!, textAlign: TextAlign.center, style: sans(17, color: C.muted, weight: FontWeight.w600)),
          ),
        ],
        const SizedBox(height: 32),
      ],
    );
  }
}

/// Left-aligned serif heading with a gold line after it.
class SideTitle extends StatelessWidget {
  const SideTitle(this.title, {super.key, this.color = C.ink});
  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Flexible(child: Text(title, style: serif(w < 600 ? 24 : 30, color: color))),
          const SizedBox(width: 16),
          Container(
            width: w < 600 ? 40 : 160,
            height: 2,
            decoration: const BoxDecoration(gradient: LinearGradient(colors: [C.gold500, Color(0x00F4B73A)])),
          ),
        ],
      ),
    );
  }
}

enum BtnKind { gold, outline, violet, navy }

class FkButton extends StatefulWidget {
  const FkButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.kind = BtnKind.gold,
    this.icon,
    this.trailing,
    this.compact = false,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final BtnKind kind;
  final IconData? icon;
  final IconData? trailing;
  final bool compact;
  final bool expand;

  @override
  State<FkButton> createState() => _FkButtonState();
}

class _FkButtonState extends State<FkButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final kind = widget.kind;
    late final Color fg;
    late final BoxDecoration deco;
    switch (kind) {
      case BtnKind.gold:
        fg = const Color(0xFF1E1452);
        deco = BoxDecoration(
          gradient: kGoldGradient,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFFFE9A8), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFF4B73A).withValues(alpha: _hover ? 0.75 : 0.5),
              blurRadius: _hover ? 26 : 18,
              offset: Offset(0, _hover ? 12 : 8),
              spreadRadius: -6,
            ),
          ],
        );
        break;
      case BtnKind.outline:
        fg = Colors.white;
        deco = BoxDecoration(
          color: Colors.white.withValues(alpha: _hover ? 0.14 : 0.04),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.8), width: 1.5),
        );
        break;
      case BtnKind.violet:
        fg = C.indigo700;
        deco = BoxDecoration(
          color: _hover ? const Color(0xFFEDE5FF) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: C.violet600, width: 1.5),
        );
        break;
      case BtnKind.navy:
        fg = Colors.white;
        deco = BoxDecoration(
          gradient: const LinearGradient(
              begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF232C86), Color(0xFF121A5A)]),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: const Color(0xFF121A5A).withValues(alpha: _hover ? 0.6 : 0.35),
                blurRadius: _hover ? 22 : 14,
                offset: const Offset(0, 8),
                spreadRadius: -6),
          ],
        );
        break;
    }
    final pad = widget.compact
        ? const EdgeInsets.symmetric(horizontal: 16, vertical: 11)
        : const EdgeInsets.symmetric(horizontal: 22, vertical: 15);
    final row = Row(
      mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.icon != null) ...[Icon(widget.icon, size: 19, color: fg), const SizedBox(width: 9)],
        Flexible(
          child: Text(widget.label,
              overflow: TextOverflow.ellipsis,
              style: sans(widget.compact ? 15 : 16, color: fg, weight: FontWeight.w800, height: 1.2)),
        ),
        if (widget.trailing != null) ...[const SizedBox(width: 9), Icon(widget.trailing, size: 19, color: fg)],
      ],
    );
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: widget.onPressed,
        onHover: (h) => setState(() => _hover = h),
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(0, _hover ? -2 : 0, 0),
          padding: pad,
          decoration: deco,
          child: row,
        ),
      ),
    );
  }
}

/// Glossy "3D" icon badge: gradient squircle with highlight, thickness and soft shadow.
class Ico3D extends StatelessWidget {
  const Ico3D({super.key, required this.icon, required this.tone, this.size = 56, this.flat = false});
  final IconData icon;
  final Tone tone;
  final double size;
  final bool flat;

  @override
  Widget build(BuildContext context) {
    final badge = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.3),
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [tone.i1, tone.i2]),
        boxShadow: [
          BoxShadow(color: Color.lerp(tone.i2, Colors.black, 0.35)!, offset: Offset(0, size * 0.08)),
          BoxShadow(
              color: tone.i2.withValues(alpha: 0.45),
              blurRadius: size * 0.4,
              offset: Offset(0, size * 0.24),
              spreadRadius: -size * 0.08),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: size * 0.1,
            top: size * 0.06,
            child: Container(
              width: size * 0.62,
              height: size * 0.38,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(size),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.white.withValues(alpha: 0.6), Colors.white.withValues(alpha: 0.0)],
                ),
              ),
            ),
          ),
          Icon(icon,
              color: Colors.white,
              size: size * 0.5,
              shadows: const [Shadow(color: Color(0x66000000), blurRadius: 3, offset: Offset(0, 1.5))]),
        ],
      ),
    );
    if (flat) return badge;
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.002)
        ..rotateX(0.2)
        ..rotateY(-0.27),
      child: badge,
    );
  }
}

/// Wraps a card with a 3D tilt that follows the mouse, and reports hover state.
class TiltHover extends StatefulWidget {
  const TiltHover({super.key, required this.builder, this.onTap, this.maxAngle = 0.08});
  final Widget Function(BuildContext context, bool hovering) builder;
  final VoidCallback? onTap;
  final double maxAngle;

  @override
  State<TiltHover> createState() => _TiltHoverState();
}

class _TiltHoverState extends State<TiltHover> {
  Offset _tilt = Offset.zero;
  bool _hover = false;

  void _onHover(PointerHoverEvent e) {
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final s = box.size;
    final dx = e.localPosition.dx / s.width - 0.5;
    final dy = e.localPosition.dy / s.height - 0.5;
    setState(() {
      _hover = true;
      _tilt = Offset(-dy * widget.maxAngle * 2, dx * widget.maxAngle * 2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      onHover: _onHover,
      onExit: (_) => setState(() {
        _hover = false;
        _tilt = Offset.zero;
      }),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: TweenAnimationBuilder<Offset>(
          tween: Tween<Offset>(end: _tilt),
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOut,
          builder: (context, v, child) => Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.0012)
              ..rotateX(v.dx)
              ..rotateY(v.dy),
            child: child,
          ),
          child: widget.builder(context, _hover),
        ),
      ),
    );
  }
}

/// Fades and slides content in when first shown.
class FadeIn extends StatelessWidget {
  const FadeIn({super.key, required this.child, this.delay = 0, this.dy = 22});
  final Widget child;
  final int delay;
  final double dy;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: 700 + delay),
      curve: Interval(delay / (700 + delay), 1, curve: Curves.easeOutCubic),
      builder: (context, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(offset: Offset(0, dy * (1 - v)), child: child),
      ),
      child: child,
    );
  }
}

/// Gold pill label (e.g. "Services Catalogue", "NEW").
class GoldTag extends StatelessWidget {
  const GoldTag(this.text, {super.key, this.small = false});
  final String text;
  final bool small;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: small ? 9 : 14, vertical: small ? 3 : 6),
      decoration: BoxDecoration(
        gradient: kGoldGradient,
        borderRadius: BorderRadius.circular(small ? 999 : 10),
        boxShadow: const [BoxShadow(color: Color(0x55D3940F), blurRadius: 10, offset: Offset(0, 4))],
      ),
      child: Text(small ? text.toUpperCase() : text,
          style: sans(small ? 10.5 : 14, color: const Color(0xFF241600), weight: FontWeight.w900, spacing: small ? 0.6 : 0)),
    );
  }
}

/// Small white circle with a chevron, used on cards.
class ChevronDot extends StatelessWidget {
  const ChevronDot({super.key, this.size = 30});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Color(0x5534268C), blurRadius: 10, offset: Offset(0, 4), spreadRadius: -2)],
      ),
      child: Icon(Icons.chevron_right_rounded, size: size * 0.62, color: C.ink),
    );
  }
}

/// Dark gradient banner at the top of inner pages.
class PageHero extends StatelessWidget {
  const PageHero({super.key, required this.eyebrow, required this.title, required this.gold, this.subtitle, this.child});
  final String eyebrow;
  final String title;
  final String gold;
  final String? subtitle;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    final size = w < 600 ? 32.0 : (w < 1000 ? 42.0 : 54.0);
    return Stack(
      children: [
        const Positioned.fill(child: HeroBackdrop()),
        Band(
          top: headerHeight(context) + (w < 600 ? 32 : 56),
          bottom: w < 600 ? 32 : 52,
          child: FadeIn(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GoldTag(eyebrow),
                const SizedBox(height: 18),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.end,
                  children: [
                    Text('$title ', style: serif(size, color: Colors.white, height: 1.15)),
                    GradientText(gold, style: serif(size, height: 1.15)),
                  ],
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 16),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: Text(subtitle!, style: sans(18, color: C.onDark, weight: FontWeight.w500, height: 1.6)),
                  ),
                ],
                if (child != null) ...[const SizedBox(height: 24), child!],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Navy-to-violet backdrop with soft coloured glows.
class HeroBackdrop extends StatelessWidget {
  const HeroBackdrop({super.key});

  @override
  Widget build(BuildContext context) {
    return const IgnorePointer(
      child: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(decoration: BoxDecoration(gradient: kHeroGradient)),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                  center: Alignment(0.8, -0.7), radius: 0.9, colors: [Color(0x998B5CF6), Color(0x008B5CF6)]),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                  center: Alignment(-0.9, 1.0), radius: 0.8, colors: [Color(0x806B38E3), Color(0x006B38E3)]),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                  center: Alignment(0.0, -0.1), radius: 0.7, colors: [Color(0x6B2563EB), Color(0x002563EB)]),
            ),
          ),
        ],
      ),
    );
  }
}

/// Text with **bold** markers rendered as bold spans.
class RichMarkdownText extends StatelessWidget {
  const RichMarkdownText(this.text, {super.key, required this.style});
  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final parts = text.split('**');
    return Text.rich(
      TextSpan(
        children: [
          for (var i = 0; i < parts.length; i++)
            TextSpan(text: parts[i], style: i.isOdd ? style.copyWith(fontWeight: FontWeight.w800, color: C.ink) : style),
        ],
      ),
    );
  }
}
