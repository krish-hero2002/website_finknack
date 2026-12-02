import 'package:flutter/material.dart';

import '../config.dart';
import '../data/app_data.dart';
import '../data/nav.dart';
import '../theme.dart';
import 'brand.dart';

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    final g = gutterFor(w);
    final wide = w >= 1100;

    Widget heading(String t) =>
        Padding(padding: const EdgeInsets.only(bottom: 12), child: Text(t, style: serif(17, color: C.gold300)));

    Widget link(String label, VoidCallback onTap) => InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Text(label, style: sans(14, color: const Color(0xFFE6E7FA), weight: FontWeight.w600)),
          ),
        );

    Widget inlineLinks(List<MapEntry<String, VoidCallback>> items) => Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            for (var i = 0; i < items.length; i++) ...[
              link(items[i].key, items[i].value),
              if (i < items.length - 1)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 9),
                  child: Text('|', style: sans(14, color: Colors.white.withValues(alpha: 0.35))),
                ),
            ],
          ],
        );

    final brandCol = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Brand(onTap: () => go(context, '/'), wrapName: true),
        const SizedBox(height: 14),
        Text('Tax, compliance, finance, legal support, business setup and digital enablement for businesses, families and NRIs.',
            style: sans(14, color: const Color(0xFFC9CBEA), weight: FontWeight.w500)),
        const SizedBox(height: 14),
        _ContactLine(label: 'Phone', value: SiteConfig.phone, onTap: () => openUrl('tel:${SiteConfig.phoneDigits}')),
        _ContactLine(label: 'Email', value: SiteConfig.email, onTap: () => openUrl('mailto:${SiteConfig.email}')),
        _ContactLine(label: 'Office', value: SiteConfig.address, onTap: () => openUrl(SiteConfig.mapsUrl)),
      ],
    );
    final quick = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        heading('Quick Links'),
        inlineLinks([
          MapEntry('Home', () => go(context, '/')),
          MapEntry('Services', () => go(context, '/services')),
          MapEntry('Our Team', () => go(context, '/team')),
          MapEntry('Blogs', () => go(context, '/blogs')),
          MapEntry('CraftWizHub', () => openUrl(SiteConfig.craftWizHubUrl)),
          MapEntry('Contact Us', () => go(context, '/contact')),
        ]),
      ],
    );
    final services = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        heading('Our Services'),
        inlineLinks([for (final c in AppData.categories) MapEntry(c.short, () => go(context, '/services/${c.id}'))]),
      ],
    );
    final follow = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        heading('Follow Us'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final e in SiteConfig.socials.entries)
              Opacity(
                opacity: e.value.isEmpty ? 0.55 : 1,
                child: InkWell(
                  onTap: e.value.isEmpty ? null : () => openUrl(e.value),
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                    ),
                    child: Text(e.key, style: sans(13, color: Colors.white, weight: FontWeight.w800)),
                  ),
                ),
              ),
          ],
        ),
      ],
    );

    Widget divided(Widget child, {bool first = false}) => Container(
          padding: EdgeInsets.only(left: first ? 0 : 26, right: 26),
          decoration: first
              ? null
              : const BoxDecoration(border: Border(left: BorderSide(color: Color(0x73F4B73A)))),
          child: child,
        );

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0A0F3E), Color(0xFF151463), Color(0xFF22137A)],
        ),
      ),
      padding: EdgeInsets.fromLTRB(g, 48, g, 22),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: kMaxContent),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (wide)
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(flex: 13, child: divided(brandCol, first: true)),
                      Expanded(flex: 8, child: divided(quick)),
                      Expanded(flex: 16, child: divided(services)),
                      Expanded(flex: 8, child: divided(follow)),
                    ],
                  ),
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [brandCol, const SizedBox(height: 28), quick, const SizedBox(height: 24), services, const SizedBox(height: 24), follow],
                ),
              const SizedBox(height: 26),
              Container(height: 1, color: const Color(0x59F4B73A)),
              const SizedBox(height: 14),
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 20,
                runSpacing: 8,
                children: [
                  Text('© ${DateTime.now().year} ${SiteConfig.firmName}. All Rights Reserved.',
                      style: sans(13.5, color: const Color(0xFFD9DBF5), weight: FontWeight.w600)),
                  TextButton(
                    onPressed: () => showDisclaimer(context),
                    child: Text('Disclaimer', style: sans(13.5, color: const Color(0xFFE6E7FA), weight: FontWeight.w700)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactLine extends StatelessWidget {
  const _ContactLine({required this.label, required this.value, required this.onTap});
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Text.rich(
          TextSpan(children: [
            TextSpan(text: '$label  ', style: sans(13.5, color: C.gold300, weight: FontWeight.w800)),
            TextSpan(text: value, style: sans(13.5, color: const Color(0xFFD9DBF5), weight: FontWeight.w600)),
          ]),
        ),
      ),
    );
  }
}

void showDisclaimer(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('Disclaimer', style: serif(24)),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 620),
        child: SingleChildScrollView(
          child: Text(
            'This website gives a general overview of the services offered by ${SiteConfig.firmName}. Actual scope, pricing, '
            'timelines and deliverables vary with the complexity of each engagement, applicable regulations and '
            'jurisdiction-specific requirements. Please consult our team for a proposal tailored to your needs.\n\n'
            'Articles, news summaries, podcast notes and the compliance deadline list are general information as of '
            'their stated dates. They are not legal, tax or investment advice. Statutory due dates can be extended or '
            'changed by the relevant authority at any time.\n\n'
            'CraftWizHub is a sister concern. Links to its website and to other external websites open in a new tab '
            'and are governed by those websites\' own terms.',
            style: sans(15, height: 1.65, weight: FontWeight.w500),
          ),
        ),
      ),
      actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Close'))],
    ),
  );
}
