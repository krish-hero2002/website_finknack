import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../data/nav.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// 18 photo cards, one per practice area.
class ServicesGrid extends StatelessWidget {
  const ServicesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final cols = w >= 1100 ? 6 : (w >= 700 ? 3 : 2);
        final gap = w < 600 ? 12.0 : 16.0;
        final itemW = (w - gap * (cols - 1)) / cols;
        return Wrap(
          spacing: gap,
          runSpacing: gap + 6,
          children: [
            for (var i = 0; i < AppData.categories.length; i++)
              SizedBox(
                width: itemW,
                child: FadeIn(delay: (i % cols) * 60, child: ServiceCard(category: AppData.categories[i])),
              ),
          ],
        );
      },
    );
  }
}

class ServiceCard extends StatelessWidget {
  const ServiceCard({super.key, required this.category});
  final PracticeArea category;

  @override
  Widget build(BuildContext context) {
    final tone = toneOf(category.tone);
    return TiltHover(
      onTap: () => go(context, '/services/${category.id}'),
      builder: (context, hover) => AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [tone.pastel, Colors.white],
          ),
          border: Border.all(color: Colors.white, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: (hover ? tone.i2 : C.indigo700).withValues(alpha: hover ? 0.35 : 0.14),
              blurRadius: hover ? 36 : 22,
              offset: Offset(0, hover ? 18 : 10),
              spreadRadius: -10,
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16), bottom: Radius.circular(4)),
                  child: AspectRatio(
                    aspectRatio: 2.1,
                    child: ShaderMask(
                      blendMode: BlendMode.dstIn,
                      shaderCallback: (r) => const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.black, Colors.black, Colors.transparent],
                        stops: [0.0, 0.74, 1.0],
                      ).createShader(r),
                      child: AnimatedScale(
                        scale: hover ? 1.07 : 1,
                        duration: const Duration(milliseconds: 600),
                        curve: Curves.easeOutCubic,
                        child: Image.asset(category.image, fit: BoxFit.cover),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 6, 14, 16),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 76),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(category.short, style: sans(15.5, color: C.ink, weight: FontWeight.w800, height: 1.28)),
                        const SizedBox(height: 4),
                        Text('${category.count} services', style: sans(12.5, color: C.muted, weight: FontWeight.w700)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const Positioned(right: 10, top: 10, child: ChevronDot()),
            if (category.isNew) const Positioned(top: -9, right: 46, child: GoldTag('New', small: true)),
          ],
        ),
      ),
    );
  }
}
