import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../data/nav.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/post_card.dart';
import '../widgets/site_page.dart';

class PostPage extends StatelessWidget {
  const PostPage({super.key, required this.postId});
  final String postId;

  @override
  Widget build(BuildContext context) {
    final post = AppData.post(postId);
    final w = screenWidth(context);
    if (post == null) {
      return SitePage(current: 'blogs', children: [
        const PageHero(eyebrow: 'Blogs', title: 'Post not', gold: 'found'),
        Band(child: FkButton(label: 'See all posts', onPressed: () => go(context, '/blogs'))),
      ]);
    }
    final body = sans(w < 600 ? 16.5 : 18, weight: FontWeight.w500, height: 1.75);
    final meta = [post.type, if (post.date.isNotEmpty) formatDate(post.date), post.read, post.desk].join('  ·  ');
    return SitePage(
      current: 'blogs',
      children: [
        Container(height: headerHeight(context), color: C.navy900),
        Band(
          top: 28,
          bottom: 64,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 860),
              child: FadeIn(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextButton.icon(
                      onPressed: () => go(context, '/blogs'),
                      icon: const Icon(Icons.arrow_back_rounded, size: 18, color: C.violet600),
                      label: Text('All posts', style: sans(15, color: C.violet600, weight: FontWeight.w800)),
                    ),
                    const SizedBox(height: 12),
                    PostCover(post: post, aspect: 21 / 9),
                    const SizedBox(height: 22),
                    Text(meta, style: sans(13.5, color: C.muted, weight: FontWeight.w800)),
                    const SizedBox(height: 10),
                    Text(post.title, style: serif(w < 600 ? 28 : 40, height: 1.2)),
                    const SizedBox(height: 20),
                    for (final b in post.blocks) _block(b, body),
                    const SizedBox(height: 10),
                    Container(height: 1, color: C.line),
                    const SizedBox(height: 14),
                    Text('General information as of the date shown, not legal, tax or investment advice. '
                        'Rules and due dates change by notification.',
                        style: sans(14, color: C.muted, weight: FontWeight.w500)),
                    const SizedBox(height: 26),
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(gradient: kBannerGradient, borderRadius: BorderRadius.circular(20)),
                      child: Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 16,
                        runSpacing: 14,
                        children: [
                          Text('Questions on this? Talk to our ${post.desk}.', style: serif(21, color: Colors.white)),
                          FkButton(
                            label: 'Ask a specialist',
                            trailing: Icons.arrow_forward_rounded,
                            onPressed: () => goContact(context, categoryId: post.practice, message: 'Regarding "${post.title}": '),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _block(PostBlock b, TextStyle body) {
    switch (b.type) {
      case 'h3':
        return Padding(
          padding: const EdgeInsets.only(top: 14, bottom: 8),
          child: Text(b.text, style: serif(24, height: 1.25)),
        );
      case 'ul':
      case 'ol':
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < b.items.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 30,
                        child: b.type == 'ol'
                            ? Text('${i + 1}.', style: body.copyWith(color: C.violet600, fontWeight: FontWeight.w900))
                            : Padding(
                                padding: const EdgeInsets.only(top: 11),
                                child: Container(
                                  width: 7,
                                  height: 7,
                                  decoration: const BoxDecoration(color: C.violet600, shape: BoxShape.circle),
                                ),
                              ),
                      ),
                      Expanded(child: RichMarkdownText(b.items[i], style: body)),
                    ],
                  ),
                ),
            ],
          ),
        );
      case 'note':
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Text(b.text, style: body.copyWith(fontSize: 15, color: C.muted)),
        );
      default:
        return Padding(padding: const EdgeInsets.only(bottom: 16), child: RichMarkdownText(b.text, style: body));
    }
  }
}
