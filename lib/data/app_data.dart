import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

class ServiceItem {
  const ServiceItem(this.name, this.desc, this.isNew);
  final String name;
  final String desc;
  final bool isNew;
}

class SubCategory {
  const SubCategory(this.name, this.items);
  final String name;
  final List<ServiceItem> items;
}

class PracticeArea {
  PracticeArea({
    required this.id,
    required this.name,
    required this.short,
    required this.intro,
    required this.icon,
    required this.tone,
    required this.isNew,
    required this.subs,
  });

  final String id;
  final String name;
  final String short;
  final String intro;
  final String icon;
  final String tone;
  final bool isNew;
  final List<SubCategory> subs;

  int get count => subs.fold<int>(0, (sum, s) => sum + s.items.length);
  String get image => 'assets/images/cards/$id.webp';

  factory PracticeArea.fromJson(Map<String, dynamic> j) {
    final subs = (j['subs'] as List).map((raw) {
      final m = raw as Map<String, dynamic>;
      final items = (m['s'] as List).map((it) {
        final l = it as List;
        return ServiceItem(l[0] as String, l[1] as String, l[2] == 1);
      }).toList();
      return SubCategory(m['n'] as String, items);
    }).toList();
    return PracticeArea(
      id: j['id'] as String,
      name: j['n'] as String,
      short: j['short'] as String,
      intro: j['d'] as String,
      icon: j['i'] as String,
      tone: j['tone'] as String,
      isNew: (j['new'] ?? 0) == 1,
      subs: subs,
    );
  }
}

class PostBlock {
  const PostBlock(this.type, this.text, this.items);
  final String type; // p, h3, ul, ol, note
  final String text;
  final List<String> items;
}

class Post {
  Post({
    required this.id,
    required this.type,
    required this.date,
    required this.read,
    required this.desk,
    required this.practice,
    required this.title,
    required this.excerpt,
    required this.topic,
    required this.blocks,
  });

  final String id;
  final String type; // Article, News, Podcast
  final String date; // yyyy-mm-dd or empty
  final String read;
  final String desk;
  final String practice;
  final String title;
  final String excerpt;
  final String topic;
  final List<PostBlock> blocks;

  factory Post.fromJson(Map<String, dynamic> j) {
    final blocks = (j['blocks'] as List).map((raw) {
      final b = raw as Map<String, dynamic>;
      final items = ((b['items'] as List?) ?? const []).map((e) => e as String).toList();
      return PostBlock(b['t'] as String, (b['text'] as String?) ?? '', items);
    }).toList();
    return Post(
      id: j['id'] as String,
      type: j['type'] as String,
      date: (j['date'] as String?) ?? '',
      read: j['read'] as String,
      desk: j['desk'] as String,
      practice: j['p'] as String,
      title: j['title'] as String,
      excerpt: j['ex'] as String,
      topic: j['topic'] as String,
      blocks: blocks,
    );
  }
}

class AppData {
  static List<PracticeArea> categories = [];
  static List<Post> posts = [];

  static Future<void> load() async {
    final cats = jsonDecode(await rootBundle.loadString('assets/data/services.json')) as List;
    categories = cats.map((e) => PracticeArea.fromJson(e as Map<String, dynamic>)).toList();
    final ps = jsonDecode(await rootBundle.loadString('assets/data/posts.json')) as List;
    posts = ps.map((e) => Post.fromJson(e as Map<String, dynamic>)).toList();
  }

  static int get totalServices => categories.fold<int>(0, (sum, c) => sum + c.count);

  static PracticeArea? category(String? id) {
    for (final c in categories) {
      if (c.id == id) return c;
    }
    return null;
  }

  static Post? post(String id) {
    for (final p in posts) {
      if (p.id == id) return p;
    }
    return null;
  }

  /// Dated posts newest first, then undated (podcasts).
  static List<Post> get postsByDate {
    final dated = posts.where((p) => p.date.isNotEmpty).toList()..sort((a, b) => b.date.compareTo(a.date));
    return [...dated, ...posts.where((p) => p.date.isEmpty)];
  }
}

const List<String> kMonths = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

String formatDate(String iso) {
  if (iso.isEmpty) return '';
  final parts = iso.split('-');
  if (parts.length != 3) return iso;
  return '${int.parse(parts[2])} ${kMonths[int.parse(parts[1]) - 1]} ${parts[0]}';
}
