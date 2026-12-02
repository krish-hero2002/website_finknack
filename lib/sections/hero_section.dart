import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../data/nav.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/hero3d.dart';

class HomeHero extends StatelessWidget {
  const HomeHero({super.key});

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    final double stageH = w >= 1240 ? 540 : (w >= 820 ? 460 : (w * 0.92).clamp(320.0, 420.0).toDouble());
    const copy = _HeroCopy();
    final stage = Hero3D(height: stageH);
    Widget content;
    if (w >= 1240) {
      content = Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Expanded(flex: 11, child: copy),
          Expanded(flex: 11, child: stage),
          const Expanded(flex: 7, child: _FeaturePills(axis: Axis.vertical)),
        ],
      );
    } else if (w >= 820) {
      content = Column(
        children: [
          Row(children: [const Expanded(child: copy), Expanded(child: stage)]),
          const SizedBox(height: 8),
          const _FeaturePills(axis: Axis.horizontal),
        ],
      );
    } else {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [copy, stage, const _FeaturePills(axis: Axis.vertical)],
      );
    }
    return Stack(
      children: [
        const Positioned.fill(child: HeroBackdrop()),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            height: 3,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0x00F4B73A), C.gold500, C.violet500, Color(0x008B5CF6)]),
            ),
          ),
        ),
        Band(top: headerHeight(context) + 24, bottom: 34, child: content),
      ],
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy();

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    final double h1 = w >= 1400 ? 60 : (w >= 1240 ? 52 : (w >= 820 ? 44 : 34));
    final h1Style = serif(h1, color: Colors.white, height: 1.12);
    return FadeIn(
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 4,
              margin: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [C.gold300, C.gold600, Color(0x00D3940F)],
                ),
              ),
            ),
            const SizedBox(width: 22),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Advisory. Compliance.', style: h1Style),
                  Wrap(
                    children: [
                      Text('Strategy. ', style: h1Style),
                      GradientText('Growth.', style: h1Style),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: Text(
                      'A multi-disciplinary professional firm offering tax, compliance, finance, legal support, business '
                      'setup, digital enablement and strategic advisory services under one premium platform.',
                      style: sans(w < 600 ? 16.5 : 18.5, color: C.onDark, weight: FontWeight.w500, height: 1.6),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 18,
                    runSpacing: 10,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Row(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.verified_rounded, color: C.gold500, size: 26),
                        const SizedBox(width: 8),
                        Text('Professional', style: sans(17, color: Colors.white, weight: FontWeight.w800)),
                      ]),
                      for (final t in const ['Reliable', 'End-to-End Support'])
                        Row(mainAxisSize: MainAxisSize.min, children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              color: C.gold500,
                              shape: BoxShape.circle,
                              boxShadow: [BoxShadow(color: C.gold500, blurRadius: 8)],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(t, style: sans(17, color: Colors.white, weight: FontWeight.w800)),
                        ]),
                    ],
                  ),
                  const SizedBox(height: 26),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      FkButton(
                        label: 'Explore ${AppData.totalServices} Services',
                        trailing: Icons.arrow_forward_rounded,
                        onPressed: () => go(context, '/services'),
                      ),
                      FkButton(
                        label: 'Talk to an Expert',
                        kind: BtnKind.outline,
                        icon: Icons.headset_mic_outlined,
                        onPressed: () => goContact(context, callback: true),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeaturePills extends StatelessWidget {
  const _FeaturePills({required this.axis});
  final Axis axis;

  @override
  Widget build(BuildContext context) {
    final pills = [
      const _Pill(lead: '360°', title: '360°\nBusiness Support', violet: false, delay: 100),
      const _Pill(icon: Icons.groups_rounded, title: 'Multi-Sector\nExpertise', violet: true, delay: 220),
      const _Pill(icon: Icons.rocket_launch_rounded, title: 'Startup to\nEnterprise Solutions', violet: false, delay: 340),
    ];
    if (axis == Axis.horizontal) {
      return Row(
        children: [
          for (var i = 0; i < pills.length; i++) ...[
            if (i > 0) const SizedBox(width: 14),
            Expanded(child: pills[i]),
          ],
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < pills.length; i++) ...[
          if (i > 0) const SizedBox(height: 16),
          pills[i],
        ],
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.title, required this.violet, this.icon, this.lead, this.delay = 0});
  final String title;
  final bool violet;
  final IconData? icon;
  final String? lead;
  final int delay;

  @override
  Widget build(BuildContext context) {
    final colors = violet
        ? const [Color(0xFF9A6BFF), Color(0xFF5A27CB)]
        : const [Color(0xFF1CC2B3), Color(0xFF0E8C86)];
    return FadeIn(
      delay: delay,
      child: TiltHover(
        onTap: () => go(context, '/services'),
        builder: (context, hover) => AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: colors),
            border: Border.all(color: Colors.white.withValues(alpha: 0.45)),
            boxShadow: [
              BoxShadow(
                color: colors.last.withValues(alpha: hover ? 0.75 : 0.5),
                blurRadius: hover ? 34 : 24,
                offset: const Offset(0, 14),
                spreadRadius: -10,
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    center: const Alignment(-0.3, -0.4),
                    colors: [Colors.white.withValues(alpha: 0.55), Colors.white.withValues(alpha: 0.12)],
                  ),
                  boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 12, offset: Offset(0, 6), spreadRadius: -4)],
                ),
                alignment: Alignment.center,
                child: lead != null
                    ? Text(lead!, style: sans(15, color: Colors.white, weight: FontWeight.w900))
                    : Icon(icon, color: Colors.white, size: 30),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(title, style: sans(18.5, color: Colors.white, weight: FontWeight.w900, height: 1.2)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
