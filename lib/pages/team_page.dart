import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../data/nav.dart';
import '../data/team.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/site_page.dart';

class TeamPage extends StatefulWidget {
  const TeamPage({super.key});

  @override
  State<TeamPage> createState() => _TeamPageState();
}

class _TeamPageState extends State<TeamPage> {
  String _group = 'all';

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    final members = kNetwork.where((m) => _group == 'all' || m.group == _group).toList();
    return SitePage(
      current: 'team',
      children: [
        const PageHero(
          eyebrow: 'Our Team',
          title: 'Our Team &',
          gold: 'Network of Firms',
          subtitle: 'Designated partners who lead every engagement, backed by a network of chartered accountants, '
              'company secretaries, cost accountants, advocates and specialists.',
        ),
        Band(
          decoration: kSoftBand,
          top: 48,
          bottom: 40,
          child: Column(
            children: [
              const SectionTitle('Designated Partners'),
              if (w >= 900)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _PartnerCard(member: kPartners[0])),
                    const SizedBox(width: 24),
                    Expanded(child: _PartnerCard(member: kPartners[1])),
                  ],
                )
              else
                Column(children: [
                  _PartnerCard(member: kPartners[0]),
                  const SizedBox(height: 18),
                  _PartnerCard(member: kPartners[1]),
                ]),
            ],
          ),
        ),
        Band(
          top: 40,
          bottom: 64,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SectionTitle('Network of Firms & Professionals'),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final g in kTeamGroups)
                    ChoiceChip(
                      label: Text(g[1], style: sans(14.5, color: C.ink, weight: FontWeight.w800)),
                      selected: _group == g[0],
                      showCheckmark: false,
                      selectedColor: C.gold300,
                      backgroundColor: Colors.white,
                      side: BorderSide(color: _group == g[0] ? C.gold500 : const Color(0xFFD9D3F2), width: 1.5),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      onSelected: (_) => setState(() => _group = g[0]),
                    ),
                ],
              ),
              const SizedBox(height: 26),
              LayoutBuilder(builder: (context, c) {
                final cols = c.maxWidth >= 1100 ? 4 : (c.maxWidth >= 760 ? 3 : 2);
                final gap = c.maxWidth < 600 ? 12.0 : 18.0;
                final iw = (c.maxWidth - gap * (cols - 1)) / cols;
                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [for (final m in members) SizedBox(width: iw, child: _MemberCard(member: m))],
                );
              }),
              const SizedBox(height: 34),
              const _JoinBand(),
            ],
          ),
        ),
      ],
    );
  }
}

class Avatar extends StatelessWidget {
  const Avatar({super.key, required this.initials, required this.tone, this.size = 90, this.goldRing = false});
  final String initials;
  final Tone tone;
  final double size;
  final bool goldRing;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [tone.i1, tone.i2]),
        border: Border.all(color: goldRing ? C.gold500 : Colors.white, width: goldRing ? 6 : 4),
        boxShadow: [BoxShadow(color: tone.i2.withValues(alpha: 0.5), blurRadius: 26, offset: const Offset(0, 14), spreadRadius: -10)],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: size * 0.08,
            left: size * 0.18,
            child: Container(
              width: size * 0.5,
              height: size * 0.3,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(size),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.white.withValues(alpha: 0.55), Colors.white.withValues(alpha: 0.0)],
                ),
              ),
            ),
          ),
          Text(initials,
              style: serif(size * 0.34, color: Colors.white, height: 1)
                  .copyWith(shadows: const [Shadow(color: Color(0x59000000), blurRadius: 6, offset: Offset(0, 2))])),
        ],
      ),
    );
  }
}

class _PartnerCard extends StatelessWidget {
  const _PartnerCard({required this.member});
  final TeamMember member;

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    final cat = member.practices.isEmpty ? null : AppData.category(member.practices.first);
    final avatar = Avatar(initials: member.initials, tone: toneOf(member.tone), size: w < 600 ? 104 : 128, goldRing: true);
    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(member.name, style: serif(w < 600 ? 28 : 36, color: Colors.white)),
        const SizedBox(height: 10),
        GoldTag(member.role),
        const SizedBox(height: 18),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            FkButton(
              label: member.cta,
              compact: true,
              onPressed: () => goContact(context,
                  categoryId: cat?.id, message: 'I would like a consultation with ${member.name} (${member.role}).'),
            ),
            FkButton(
              label: cat?.short ?? 'All ${AppData.totalServices} services',
              kind: BtnKind.outline,
              compact: true,
              onPressed: () => go(context, cat == null ? '/services' : '/services/${cat.id}'),
            ),
          ],
        ),
      ],
    );
    return TiltHover(
      maxAngle: 0.04,
      builder: (context, hover) => Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
          boxShadow: const [BoxShadow(color: Color(0xF22A1A8C), blurRadius: 60, offset: Offset(0, 34), spreadRadius: -34)],
        ),
        child: Stack(
          children: [
            const Positioned.fill(child: HeroBackdrop()),
            Padding(
              padding: EdgeInsets.all(w < 600 ? 24 : 36),
              child: w < 600
                  ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [avatar, const SizedBox(height: 18), details])
                  : Row(children: [avatar, const SizedBox(width: 26), Expanded(child: details)]),
            ),
          ],
        ),
      ),
    );
  }
}

class _MemberCard extends StatelessWidget {
  const _MemberCard({required this.member});
  final TeamMember member;

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    // Practices may include tags that are not service areas (e.g. 'food-court'):
    // those show as plain labels, and the card falls back to the member's tone.
    final first = member.practices.isEmpty ? null : AppData.category(member.practices.first);
    final tone = toneOf(first?.tone ?? member.tone);
    return TiltHover(
      maxAngle: 0.07,
      builder: (context, hover) => AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.fromLTRB(14, w < 600 ? 20 : 26, 14, 18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [tone.pastel, Colors.white],
            stops: const [0.0, 0.62],
          ),
          border: Border.all(color: Colors.white, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: (hover ? tone.i2 : C.indigo700).withValues(alpha: hover ? 0.3 : 0.12),
              blurRadius: hover ? 40 : 28,
              offset: const Offset(0, 16),
              spreadRadius: -20,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Avatar(initials: member.initials, tone: tone, size: w < 600 ? 72 : 88),
            const SizedBox(height: 12),
            Text(member.name, textAlign: TextAlign.center, style: serif(w < 600 ? 18 : 21)),
            const SizedBox(height: 6),
            Text(member.role,
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: sans(w < 600 ? 13.5 : 15, color: C.text, weight: FontWeight.w800, height: 1.35)),
            const SizedBox(height: 10),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final id in member.practices)
                  InkWell(
                    onTap: AppData.category(id) == null ? null : () => go(context, '/services/$id'),
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: C.line),
                      ),
                      child: Text(AppData.category(id)?.short ?? _tagLabel(id),
                          style: sans(12, color: C.violet600, weight: FontWeight.w800, height: 1.2)),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            FkButton(
              label: 'Consult',
              kind: BtnKind.navy,
              compact: true,
              onPressed: () => goContact(context,
                  categoryId: first?.id, message: 'I would like to consult ${member.name} (${member.role}) about: '),
            ),
          ],
        ),
      ),
    );
  }

  /// 'food-court' -> 'Food Court'
  static String _tagLabel(String id) => id
      .split(RegExp(r'[-_\s]+'))
      .where((p) => p.isNotEmpty)
      .map((p) => p[0].toUpperCase() + p.substring(1))
      .join(' ');
}

class _JoinBand extends StatelessWidget {
  const _JoinBand();

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Are you a professional or a firm?', style: serif(w < 600 ? 22 : 28, color: Colors.white)),
        const SizedBox(height: 6),
        Text('Join the FIN-KNACK network and work with us on client engagements across India.',
            style: sans(16, color: const Color(0xFFDCD9FA), weight: FontWeight.w500)),
      ],
    );
    final button = FkButton(
      label: 'Join our network',
      onPressed: () => goContact(context,
          categoryId: 'multiple', message: 'I would like to join the FIN-KNACK network. My profession and area of practice: '),
    );
    return Container(
      padding: EdgeInsets.all(w < 600 ? 22 : 30),
      decoration: BoxDecoration(gradient: kBannerGradient, borderRadius: BorderRadius.circular(24)),
      child: w < 760
          ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [text, const SizedBox(height: 16), button])
          : Row(children: [Expanded(child: text), const SizedBox(width: 20), button]),
    );
  }
}
