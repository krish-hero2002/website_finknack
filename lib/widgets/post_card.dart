import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../data/nav.dart';
import '../theme.dart';
import 'common.dart';

/// Photo cover for a post, with type tag, chevron and (for podcasts) a waveform.
class PostCover extends StatelessWidget {
  const PostCover({super.key, required this.post, this.aspect = 16 / 9, this.hover = false});
  final Post post;
  final double aspect;
  final bool hover;

  @override
  Widget build(BuildContext context) {
    final cat = AppData.category(post.practice);
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: aspect,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (cat != null)
              AnimatedScale(
                scale: hover ? 1.06 : 1,
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeOutCubic,
                child: Image.asset(cat.image, fit: BoxFit.cover),
              )
            else
              const DecoratedBox(decoration: BoxDecoration(gradient: kBannerGradient)),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x000C1243), Color(0x800C1243)],
                  stops: [0.4, 1.0],
                ),
              ),
            ),
            Positioned(left: 12, top: 12, child: GoldTag(post.type, small: true)),
            const Positioned(right: 12, top: 12, child: ChevronDot(size: 32)),
            if (post.type == 'Podcast') const Positioned(left: 16, bottom: 14, child: _Wave()),
          ],
        ),
      ),
    );
  }
}

class _Wave extends StatelessWidget {
  const _Wave();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (var i = 0; i < 22; i++)
          Container(
            width: 4,
            height: 8.0 + ((i * 37) % 30),
            margin: const EdgeInsets.only(right: 3),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.92), borderRadius: BorderRadius.circular(4)),
          ),
      ],
    );
  }
}

class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post});
  final Post post;

  @override
  Widget build(BuildContext context) {
    final meta = [if (post.date.isNotEmpty) formatDate(post.date), post.read, post.desk].join('  ·  ');
    return TiltHover(
      maxAngle: 0.05,
      onTap: () => go(context, '/blogs/${post.id}'),
      builder: (context, hover) => AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: C.line),
          boxShadow: [
            BoxShadow(
              color: C.indigo700.withValues(alpha: hover ? 0.3 : 0.1),
              blurRadius: hover ? 40 : 24,
              offset: Offset(0, hover ? 20 : 10),
              spreadRadius: -16,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PostCover(post: post, hover: hover),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(meta, style: sans(12.5, color: C.muted, weight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  Text(post.title, style: serif(19, height: 1.3)),
                  const SizedBox(height: 8),
                  Text(post.excerpt, maxLines: 3, overflow: TextOverflow.ellipsis, style: sans(15, color: C.muted, weight: FontWeight.w500)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(post.type == 'Podcast' ? 'Episode notes' : 'Read more',
                          style: sans(14.5, color: C.violet600, weight: FontWeight.w900)),
                      const SizedBox(width: 6),
                      AnimatedSlide(
                        offset: Offset(hover ? 0.25 : 0, 0),
                        duration: const Duration(milliseconds: 250),
                        child: const Icon(Icons.arrow_forward_rounded, size: 18, color: C.violet600),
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
