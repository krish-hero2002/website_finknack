import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../data/nav.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/site_page.dart';

class ServicesPage extends StatefulWidget {
  const ServicesPage({super.key, this.initialCategory});
  final String? initialCategory;

  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage> {
  late String _cat = AppData.category(widget.initialCategory)?.id ?? AppData.categories.first.id;
  final TextEditingController _search = TextEditingController();
  final ScrollController _scroll = ScrollController();
  final GlobalKey _bodyKey = GlobalKey();
  String _query = '';

  static const List<String> _quick = [
    'GST refund', 'Trademark', 'ISO 27001', 'NRI', 'Labour Codes', 'IPO',
    'EPR', 'Patent', 'Virtual CFO', 'Payroll', 'FSSAI', 'Mutual funds',
  ];

  @override
  void dispose() {
    _search.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _pick(String id) {
    setState(() {
      _cat = id;
      _query = '';
      _search.clear();
    });
    final ctx = _bodyKey.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 450), curve: Curves.easeOutCubic, alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart);
    }
  }

  void _setQuery(String q) => setState(() => _query = q.trim());

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    final desktop = w >= 1040;
    final searchBox = Container(
      constraints: const BoxConstraints(maxWidth: 780),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [BoxShadow(color: Color(0x99070B2C), blurRadius: 40, offset: Offset(0, 18), spreadRadius: -18)],
      ),
      child: TextField(
        controller: _search,
        onChanged: _setQuery,
        style: sans(17, color: C.ink, weight: FontWeight.w700),
        decoration: InputDecoration(
          hintText: 'Try GST refund, trademark, ISO 27001, NRI…',
          hintStyle: sans(16.5, color: const Color(0xFF7C80A6), weight: FontWeight.w600),
          prefixIcon: const Icon(Icons.search_rounded, color: C.violet600),
          suffixIcon: _query.isEmpty
              ? null
              : IconButton(
                  tooltip: 'Clear search',
                  onPressed: () {
                    _search.clear();
                    _setQuery('');
                  },
                  icon: const Icon(Icons.close_rounded),
                ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
        ),
      ),
    );
    final quick = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final q in _quick)
          ActionChip(
            label: Text(q, style: sans(13.5, color: Colors.white, weight: FontWeight.w700)),
            backgroundColor: Colors.white.withValues(alpha: 0.08),
            side: BorderSide(color: Colors.white.withValues(alpha: 0.35)),
            shape: const StadiumBorder(),
            onPressed: () {
              _search.text = q;
              _setQuery(q);
            },
          ),
      ],
    );
    return SitePage(
      current: 'services',
      controller: _scroll,
      children: [
        PageHero(
          eyebrow: 'Services Catalogue',
          title: '${AppData.totalServices} services.',
          gold: 'Find yours fast.',
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [searchBox, const SizedBox(height: 14), quick]),
        ),
        Band(
          key: _bodyKey,
          decoration: kSoftBand,
          top: 32,
          bottom: 64,
          child: desktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 310, child: _Rail(current: _query.isEmpty ? _cat : '', onPick: _pick)),
                    const SizedBox(width: 36),
                    Expanded(child: _content()),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _ChipRail(current: _query.isEmpty ? _cat : '', onPick: _pick),
                    const SizedBox(height: 18),
                    _content(),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _content() {
    if (_query.isNotEmpty) return _SearchResults(query: _query);
    final c = AppData.category(_cat)!;
    return FadeIn(
      key: ValueKey(c.id),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _CategoryHeader(category: c),
          for (final s in c.subs) _SubGroup(title: s.name, items: s.items, category: c),
        ],
      ),
    );
  }
}

class _Rail extends StatelessWidget {
  const _Rail({required this.current, required this.onPick});
  final String current;
  final void Function(String id) onPick;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: C.line),
        boxShadow: const [BoxShadow(color: Color(0x2634268C), blurRadius: 40, offset: Offset(0, 20), spreadRadius: -30)],
      ),
      child: Column(
        children: [
          for (final c in AppData.categories)
            _RailItem(category: c, active: c.id == current, onTap: () => onPick(c.id)),
        ],
      ),
    );
  }
}

class _RailItem extends StatelessWidget {
  const _RailItem({required this.category, required this.active, required this.onTap});
  final PracticeArea category;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 3),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          hoverColor: toneOf(category.tone).pastel,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: active ? const LinearGradient(colors: [Color(0xFF2A2F9C), Color(0xFF4B1FB8)]) : null,
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(9),
                  child: Image.asset(category.image, width: 40, height: 32, fit: BoxFit.cover),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(category.short,
                      style: sans(14.5, color: active ? Colors.white : C.ink, weight: FontWeight.w700, height: 1.25)),
                ),
                Text('${category.count}', style: sans(12.5, color: active ? C.gold300 : C.muted, weight: FontWeight.w800)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ChipRail extends StatelessWidget {
  const _ChipRail({required this.current, required this.onPick});
  final String current;
  final void Function(String id) onPick;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: AppData.categories.length,
        separatorBuilder: (context, i) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final c = AppData.categories[i];
          final active = c.id == current;
          return InkWell(
            onTap: () => onPick(c.id),
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: const EdgeInsets.fromLTRB(6, 6, 12, 6),
              decoration: BoxDecoration(
                color: active ? null : Colors.white,
                gradient: active ? const LinearGradient(colors: [Color(0xFF2A2F9C), Color(0xFF4B1FB8)]) : null,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: C.line),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(9),
                    child: Image.asset(c.image, width: 40, height: 40, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 8),
                  Text(c.short, style: sans(14, color: active ? Colors.white : C.ink, weight: FontWeight.w800)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CategoryHeader extends StatelessWidget {
  const _CategoryHeader({required this.category});
  final PracticeArea category;

  @override
  Widget build(BuildContext context) {
    final tone = toneOf(category.tone);
    final w = screenWidth(context);
    final text = Padding(
      padding: EdgeInsets.all(w < 600 ? 20 : 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('${category.count} SERVICES${category.isNew ? '  ·  NEW PRACTICE' : ''}',
              style: sans(13, color: C.muted, weight: FontWeight.w900, spacing: 1)),
          const SizedBox(height: 8),
          Text(category.name, style: serif(w < 600 ? 26 : 34)),
          const SizedBox(height: 10),
          Text(category.intro, style: sans(16, weight: FontWeight.w500)),
          const SizedBox(height: 18),
          FkButton(
            label: 'Enquire now',
            trailing: Icons.arrow_forward_rounded,
            onPressed: () => goContact(context, categoryId: category.id),
          ),
        ],
      ),
    );
    final image = Stack(
      fit: StackFit.expand,
      children: [
        ShaderMask(
          blendMode: BlendMode.dstIn,
          shaderCallback: (r) => LinearGradient(
            begin: w >= 760 ? Alignment.centerLeft : Alignment.topCenter,
            end: w >= 760 ? Alignment.centerRight : Alignment.bottomCenter,
            colors: w >= 760 ? const [Colors.transparent, Colors.black] : const [Colors.black, Colors.transparent],
            stops: w >= 760 ? const [0.0, 0.3] : const [0.6, 1.0],
          ).createShader(r),
          child: Image.asset(category.image, fit: BoxFit.cover),
        ),
        Positioned(right: 16, top: 16, child: Ico3D(icon: iconOf(category.icon), tone: tone, size: 56)),
      ],
    );
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [tone.pastel, Colors.white]),
        border: Border.all(color: Colors.white, width: 1.5),
        boxShadow: const [BoxShadow(color: Color(0x4D34268C), blurRadius: 44, offset: Offset(0, 24), spreadRadius: -28)],
      ),
      child: w >= 760
          ? ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 280),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [Expanded(flex: 13, child: text), Expanded(flex: 10, child: image)],
                ),
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [SizedBox(height: 190, child: image), text],
            ),
    );
  }
}

class _SubGroup extends StatelessWidget {
  const _SubGroup({required this.title, required this.items, required this.category, this.showCategory = false});
  final String title;
  final List<ServiceItem> items;
  final PracticeArea category;
  final bool showCategory;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  if (showCategory) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(7),
                      child: Image.asset(category.image, width: 38, height: 28, fit: BoxFit.cover),
                    ),
                    const SizedBox(width: 10),
                  ],
                  Flexible(
                    child: Text(title.toUpperCase(),
                        style: sans(13, color: C.violet600, weight: FontWeight.w900, spacing: 1.2)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      height: 2,
                      decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0x598B5CF6), Color(0x008B5CF6)])),
                    ),
                  ),
                ],
              ),
            ),
          LayoutBuilder(builder: (context, c) {
            final cols = c.maxWidth >= 640 ? 2 : 1;
            const gap = 12.0;
            final iw = (c.maxWidth - gap * (cols - 1)) / cols;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [for (final it in items) SizedBox(width: iw, child: _ServiceTile(item: it, category: category))],
            );
          }),
        ],
      ),
    );
  }
}

class _ServiceTile extends StatefulWidget {
  const _ServiceTile({required this.item, required this.category});
  final ServiceItem item;
  final PracticeArea category;

  @override
  State<_ServiceTile> createState() => _ServiceTileState();
}

class _ServiceTileState extends State<_ServiceTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final tone = toneOf(widget.category.tone);
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        transform: Matrix4.translationValues(0, _hover ? -2 : 0, 0),
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _hover ? tone.i2.withValues(alpha: 0.4) : C.line),
          boxShadow: [
            if (_hover) BoxShadow(color: tone.i2.withValues(alpha: 0.25), blurRadius: 30, offset: const Offset(0, 16), spreadRadius: -18),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.item.name, style: sans(16, color: C.ink, weight: FontWeight.w800, height: 1.32)),
            const SizedBox(height: 6),
            Text(widget.item.desc, style: sans(14.5, color: C.muted, weight: FontWeight.w500)),
            const SizedBox(height: 6),
            Row(
              children: [
                if (widget.item.isNew) const GoldTag('New', small: true),
                const Spacer(),
                TextButton.icon(
                  onPressed: () => goContact(context,
                      categoryId: widget.category.id,
                      message: 'I would like to know more about ${widget.item.name}: the documents needed, the timeline and your fees.'),
                  iconAlignment: IconAlignment.end,
                  icon: const Icon(Icons.arrow_forward_rounded, size: 17, color: C.violet600),
                  label: Text('Enquire', style: sans(14.5, color: C.violet600, weight: FontWeight.w900)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchResults extends StatelessWidget {
  const _SearchResults({required this.query});
  final String query;

  @override
  Widget build(BuildContext context) {
    final terms = query.toLowerCase().split(RegExp(r'\s+')).where((t) => t.isNotEmpty).toList();
    final groups = <MapEntry<PracticeArea, List<ServiceItem>>>[];
    var total = 0;
    for (final c in AppData.categories) {
      final hits = <ServiceItem>[];
      for (final s in c.subs) {
        for (final it in s.items) {
          final hay = '${it.name} ${it.desc} ${s.name} ${c.name}'.toLowerCase();
          if (terms.every(hay.contains)) hits.add(it);
        }
      }
      if (hits.isNotEmpty) {
        groups.add(MapEntry(c, hits));
        total += hits.length;
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('$total ${total == 1 ? 'match' : 'matches'} for “$query”', style: serif(26)),
        if (groups.isEmpty)
          Container(
            margin: const EdgeInsets.only(top: 20),
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: const Color(0xFFCFC8EE), width: 1.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Nothing matched that search.', style: serif(22)),
                const SizedBox(height: 8),
                Text('Try a shorter word or a form name such as GSTR-9, or send us your query and we will tell you which service fits.',
                    style: sans(15.5, color: C.muted, weight: FontWeight.w500)),
                const SizedBox(height: 16),
                FkButton(label: 'Ask us directly', kind: BtnKind.navy, onPressed: () => goContact(context)),
              ],
            ),
          ),
        for (final g in groups)
          _SubGroup(title: '${g.key.short} · ${g.value.length}', items: g.value, category: g.key, showCategory: true),
      ],
    );
  }
}
