import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../config.dart';
import '../data/app_data.dart';
import '../data/nav.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// Home: blog topic tiles + latest posts, next to the CraftWizHub banner.
class BlogsAndSister extends StatelessWidget {
  const BlogsAndSister({super.key});

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    const blogs = _BlogsColumn();
    const sister = CraftWizHubBanner();
    if (w >= 1180) {
      return const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [Expanded(child: blogs), SizedBox(width: 40), Expanded(child: sister)],
      );
    }
    return const Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [blogs, SizedBox(height: 32), sister]);
  }
}

class _BlogsColumn extends StatelessWidget {
  const _BlogsColumn();

  @override
  Widget build(BuildContext context) {
    final tiles = <Widget>[
      const _BlogTile(title: 'Latest GST & Tax Updates', topic: 'gst', icon: Icons.article_outlined, tone: 'blue',
          image: 'taxation', overlay: Color(0xF518166E)),
      const _BlogTile(title: 'Business Growth Insights', topic: 'growth', icon: Icons.trending_up_rounded, tone: 'mint',
          image: 'financial-planning', overlay: Color(0xF5085C60)),
      const _BlogTile(title: 'Tax & Compliance Articles', topic: 'compliance', icon: Icons.balance_rounded, tone: 'cream',
          image: 'compliances', overlay: Color(0xF53E1A96)),
      const _BlogTile(title: 'Expert Podcasts', topic: 'podcast', icon: Icons.mic_none_rounded, tone: 'pink',
          image: '', overlay: Color(0xF54A1A8E)),
    ];
    final latest = AppData.postsByDate.where((p) => p.date.isNotEmpty).take(3).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SideTitle('Blogs, News, Articles & Podcasts'),
        LayoutBuilder(builder: (context, c) {
          final cols = c.maxWidth >= 560 ? 4 : 2;
          const gap = 12.0;
          final iw = (c.maxWidth - gap * (cols - 1)) / cols;
          return Wrap(spacing: gap, runSpacing: gap, children: [for (final t in tiles) SizedBox(width: iw, child: t)]);
        }),
        const SizedBox(height: 16),
        for (final p in latest)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _LatestRow(post: p),
          ),
      ],
    );
  }
}

class _BlogTile extends StatelessWidget {
  const _BlogTile({required this.title, required this.topic, required this.icon, required this.tone, required this.image, required this.overlay});
  final String title;
  final String topic;
  final IconData icon;
  final String tone;
  final String image;
  final Color overlay;

  @override
  Widget build(BuildContext context) {
    return TiltHover(
      maxAngle: 0.1,
      onTap: () => go(context, '/blogs?topic=$topic'),
      builder: (context, hover) => ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          height: 160,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (image.isNotEmpty)
                AnimatedScale(
                  scale: hover ? 1.08 : 1,
                  duration: const Duration(milliseconds: 700),
                  child: Image.asset('assets/images/cards/$image.webp', fit: BoxFit.cover),
                )
              else
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFA24BE8), Color(0xFF4A1A8E)],
                    ),
                  ),
                ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [overlay.withValues(alpha: 0.05), overlay],
                    stops: const [0.0, 0.78],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Ico3D(icon: icon, tone: toneOf(tone), size: 46),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(right: 26),
                      child: Text(title, style: sans(15.5, color: Colors.white, weight: FontWeight.w900, height: 1.2)),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 12,
                bottom: 12,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.22),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
                  ),
                  child: const Icon(Icons.chevron_right_rounded, size: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LatestRow extends StatelessWidget {
  const _LatestRow({required this.post});
  final Post post;

  @override
  Widget build(BuildContext context) {
    final news = post.type == 'News';
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => go(context, '/blogs/${post.id}'),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), border: Border.all(color: C.line)),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: news ? toneOf('mint').pastel : toneOf('lav').pastel,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Text(post.type.toUpperCase(),
                    style: sans(11, color: news ? C.teal600 : C.violet600, weight: FontWeight.w900, spacing: 0.6)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(post.title,
                    maxLines: 1, overflow: TextOverflow.ellipsis, style: sans(15, color: C.ink, weight: FontWeight.w800)),
              ),
              const SizedBox(width: 12),
              Text(formatDate(post.date), style: sans(12.5, color: C.muted, weight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Sister-concern banner linking to craftwizhub.space.
class CraftWizHubBanner extends StatelessWidget {
  const CraftWizHubBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const GoldTag('Explore Our Sister Concern'),
        const SizedBox(height: 18),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 14,
          runSpacing: 8,
          children: [
            const _HexMark(),
            Text('CraftWizHub', style: serif(w < 600 ? 26 : 34, color: Colors.white, height: 1.1)),
            Container(
              padding: const EdgeInsets.only(left: 14),
              decoration: BoxDecoration(border: Border(left: BorderSide(color: Colors.white.withValues(alpha: 0.5), width: 2))),
              child: Text('Technical & Digital Solutions', style: sans(16.5, color: const Color(0xFFE7E4FF), weight: FontWeight.w800)),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text('Our sister concern builds the websites, business applications, AI tools and automations our clients run on.',
            style: sans(16, color: const Color(0xFFDCD9FA), weight: FontWeight.w500)),
        const SizedBox(height: 12),
        Text('Website Development  |  Business Applications  |  AI & Automation  |  SEO & Social Media',
            style: sans(14, color: Colors.white, weight: FontWeight.w700)),
        const SizedBox(height: 20),
        FkButton(
          label: 'Visit CraftWizHub',
          trailing: Icons.north_east_rounded,
          onPressed: () => openUrl(SiteConfig.craftWizHubUrl),
        ),
      ],
    );
    return Container(
      padding: EdgeInsets.all(w < 600 ? 22 : 32),
      decoration: BoxDecoration(
        gradient: kBannerGradient,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
        boxShadow: const [BoxShadow(color: Color(0x992A1A8C), blurRadius: 50, offset: Offset(0, 26), spreadRadius: -24)],
      ),
      child: Stack(
        children: [
          const Positioned(
            right: -60,
            top: -60,
            child: IgnorePointer(
              child: SizedBox(
                width: 260,
                height: 260,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(colors: [Color(0x5938BDF8), Color(0x0038BDF8)]),
                  ),
                ),
              ),
            ),
          ),
          if (w >= 760)
            Row(children: [Expanded(flex: 13, child: text), const SizedBox(width: 12), const Expanded(flex: 9, child: _FloatingLaptop())])
          else
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [text, const SizedBox(height: 8), const _FloatingLaptop()]),
        ],
      ),
    );
  }
}

class _HexMark extends StatelessWidget {
  const _HexMark();

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _HexClipper(),
      child: Container(
        width: 54,
        height: 60,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF60A5FA), Color(0xFF8B5CF6), Color(0xFFC026D3)],
          ),
        ),
        alignment: Alignment.center,
        child: Text('CW', style: sans(18, color: Colors.white, weight: FontWeight.w900, height: 1)),
      ),
    );
  }
}

class _HexClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size s) {
    final p = Path();
    for (var i = 0; i < 6; i++) {
      final a = (math.pi / 3) * i - math.pi / 2;
      final x = s.width / 2 + math.cos(a) * s.width / 2;
      final y = s.height / 2 + math.sin(a) * s.height / 2;
      if (i == 0) {
        p.moveTo(x, y);
      } else {
        p.lineTo(x, y);
      }
    }
    return p..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _FloatingLaptop extends StatefulWidget {
  const _FloatingLaptop();

  @override
  State<_FloatingLaptop> createState() => _FloatingLaptopState();
}

class _FloatingLaptopState extends State<_FloatingLaptop> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, child) {
          final t = Curves.easeInOut.transform(_c.value);
          return Transform.translate(
            offset: Offset(0, -8 * t),
            child: Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.0015)
                ..rotateX(0.22)
                ..rotateY(-0.38 + 0.06 * t),
              child: child,
            ),
          );
        },
        child: Center(
          child: SizedBox(
            width: 278,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 150,
                  margin: const EdgeInsets.symmetric(horizontal: 14),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12), bottom: Radius.circular(4)),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF2A2F8F), Color(0xFF120F4A)],
                    ),
                    border: Border.all(color: const Color(0xFF3B3FA8), width: 3),
                    boxShadow: const [BoxShadow(color: Color(0x7338BDF8), blurRadius: 40)],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      gradient: const LinearGradient(colors: [Color(0xFF1E3A8A), Color(0xFF5B21B6)]),
                    ),
                    alignment: Alignment.center,
                    child: Text('</>',
                        style: serif(40, color: const Color(0xFF7DD3FC)).copyWith(
                          shadows: const [Shadow(color: Color(0xE67DD3FC), blurRadius: 20)],
                        )),
                  ),
                ),
                Container(
                  height: 12,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(14)),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFFC7C9F5), Color(0xFF6F73C9)],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
