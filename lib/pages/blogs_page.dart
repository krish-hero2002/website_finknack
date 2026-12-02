import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../data/nav.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/post_card.dart';
import '../widgets/site_page.dart';

class BlogsPage extends StatefulWidget {
  const BlogsPage({super.key, this.initialTopic});
  final String? initialTopic;

  @override
  State<BlogsPage> createState() => _BlogsPageState();
}

class _BlogsPageState extends State<BlogsPage> {
  static const List<List<String>> _filters = [
    ['all', 'All'],
    ['gst', 'GST & Tax Updates'],
    ['growth', 'Business Growth'],
    ['compliance', 'Tax & Compliance'],
    ['podcast', 'Podcasts'],
  ];
  late String _topic = _filters.any((f) => f[0] == widget.initialTopic) ? widget.initialTopic! : 'all';

  @override
  Widget build(BuildContext context) {
    final list = _topic == 'all' ? AppData.postsByDate : AppData.postsByDate.where((p) => p.topic == _topic).toList();
    final featured = list.isEmpty ? null : list.first;
    final rest = list.length > 1 ? list.sublist(1) : <Post>[];
    return SitePage(
      current: 'blogs',
      children: [
        PageHero(
          eyebrow: 'Blogs',
          title: 'News, Articles',
          gold: '& Podcasts',
          subtitle: 'Regulatory news, practical articles and episodes of The Knack, our podcast for founders, finance teams and families.',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final f in _filters)
                ChoiceChip(
                  label: Text(f[1], style: sans(14.5, color: _topic == f[0] ? const Color(0xFF1E1452) : Colors.white, weight: FontWeight.w800)),
                  selected: _topic == f[0],
                  showCheckmark: false,
                  selectedColor: C.gold500,
                  backgroundColor: Colors.white.withValues(alpha: 0.06),
                  side: BorderSide(color: _topic == f[0] ? const Color(0xFFFFE9A8) : Colors.white.withValues(alpha: 0.45), width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  onSelected: (_) => setState(() => _topic = f[0]),
                ),
            ],
          ),
        ),
        Band(
          decoration: kSoftBand,
          top: 36,
          bottom: 64,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (featured != null) _Featured(post: featured),
              const SizedBox(height: 24),
              LayoutBuilder(builder: (context, c) {
                final cols = c.maxWidth >= 1040 ? 3 : (c.maxWidth >= 640 ? 2 : 1);
                const gap = 20.0;
                final iw = (c.maxWidth - gap * (cols - 1)) / cols;
                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [for (final p in rest) SizedBox(width: iw, child: PostCard(post: p))],
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}

class _Featured extends StatelessWidget {
  const _Featured({required this.post});
  final Post post;

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    final meta = [if (post.date.isNotEmpty) formatDate(post.date), post.read, post.desk].join('  ·  ');
    final body = Padding(
      padding: EdgeInsets.all(w < 900 ? 8 : 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(meta, style: sans(13, color: C.muted, weight: FontWeight.w800)),
          const SizedBox(height: 10),
          Text(post.title, style: serif(w < 600 ? 24 : 34, height: 1.22)),
          const SizedBox(height: 12),
          Text(post.excerpt, style: sans(16.5, color: C.muted, weight: FontWeight.w500)),
          const SizedBox(height: 18),
          FkButton(
            label: post.type == 'Podcast' ? 'Episode notes' : 'Read the ${post.type.toLowerCase()}',
            trailing: Icons.arrow_forward_rounded,
            onPressed: () => go(context, '/blogs/${post.id}'),
          ),
        ],
      ),
    );
    return TiltHover(
      maxAngle: 0.025,
      onTap: () => go(context, '/blogs/${post.id}'),
      builder: (context, hover) => AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: C.line),
          boxShadow: [
            BoxShadow(
              color: C.indigo700.withValues(alpha: hover ? 0.3 : 0.12),
              blurRadius: 50,
              offset: const Offset(0, 24),
              spreadRadius: -30,
            ),
          ],
        ),
        child: w >= 900
            ? Row(
                children: [
                  Expanded(flex: 12, child: PostCover(post: post, hover: hover)),
                  const SizedBox(width: 24),
                  Expanded(flex: 10, child: body),
                ],
              )
            : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [PostCover(post: post, hover: hover), body]),
      ),
    );
  }
}
