import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../config.dart';
import '../data/app_data.dart';
import '../data/nav.dart';
import '../theme.dart';
import 'brand.dart';
import 'common.dart';

/// Fixed top bar: logo, navigation with a Services mega menu, and the consultation button.
class SiteHeader extends StatefulWidget {
  const SiteHeader({super.key, required this.current});
  final String current;

  @override
  State<SiteHeader> createState() => _SiteHeaderState();
}

class _SiteHeaderState extends State<SiteHeader> {
  final MenuController _menu = MenuController();

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    final desktop = w >= 1360;
    final g = gutterFor(w);
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          height: headerHeight(context),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
              const Color(0xFF090E3A).withValues(alpha: 0.95),
              const Color(0xFF16145C).withValues(alpha: 0.95),
              const Color(0xFF2A1A78).withValues(alpha: 0.95),
            ]),
            border: Border(bottom: BorderSide(color: Colors.white.withValues(alpha: 0.08))),
          ),
          padding: EdgeInsets.symmetric(horizontal: g),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1520),
              child: Row(
                children: [
                  if (desktop)
                    Brand(onTap: () => go(context, '/'))
                  else
                    Flexible(child: Brand(compact: w < 640, onTap: () => go(context, '/'))),
                  const SizedBox(width: 16),
                  if (desktop) ...[
                    const Spacer(),
                    _NavLink(label: 'Home', active: widget.current == 'home', onTap: () => go(context, '/')),
                    MenuAnchor(
                      controller: _menu,
                      alignmentOffset: const Offset(-380, 6),
                      style: const MenuStyle(
                        backgroundColor: WidgetStatePropertyAll(Colors.white),
                        surfaceTintColor: WidgetStatePropertyAll(Colors.white),
                        elevation: WidgetStatePropertyAll(14),
                        padding: WidgetStatePropertyAll(EdgeInsets.all(16)),
                        shape: WidgetStatePropertyAll(
                            RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(18)))),
                      ),
                      menuChildren: [
                        _MegaMenu(onPick: (route) {
                          _menu.close();
                          go(context, route);
                        }),
                      ],
                      builder: (context, controller, child) => MouseRegion(
                        onEnter: (_) {
                          if (!controller.isOpen) controller.open();
                        },
                        child: _NavLink(
                          label: 'Services',
                          chevron: true,
                          active: widget.current == 'services',
                          onTap: () => go(context, '/services'),
                        ),
                      ),
                    ),
                    _NavLink(label: 'Our Team', active: widget.current == 'team', onTap: () => go(context, '/team')),
                    _NavLink(label: 'Blogs', active: widget.current == 'blogs', onTap: () => go(context, '/blogs')),
                    _NavLink(label: 'CraftWizHub', onTap: () => openUrl(SiteConfig.craftWizHubUrl), external: true),
                    _NavLink(label: 'Contact Us', active: widget.current == 'contact', onTap: () => go(context, '/contact')),
                    const SizedBox(width: 18),
                    FkButton(
                      label: 'Book Consultation',
                      icon: Icons.calendar_month_rounded,
                      compact: true,
                      onPressed: () => goContact(context),
                    ),
                  ] else ...[
                    const Spacer(),
                    Builder(
                      builder: (context) => IconButton(
                        tooltip: 'Open menu',
                        onPressed: () => Scaffold.of(context).openEndDrawer(),
                        style: IconButton.styleFrom(
                          side: BorderSide(color: Colors.white.withValues(alpha: 0.45), width: 1.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        icon: const Icon(Icons.menu_rounded, color: Colors.white),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({required this.label, required this.onTap, this.active = false, this.chevron = false, this.external = false});
  final String label;
  final VoidCallback onTap;
  final bool active;
  final bool chevron;
  final bool external;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.active;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: InkWell(
        onTap: widget.onTap,
        onHover: (h) => setState(() => _hover = h),
        borderRadius: BorderRadius.circular(999),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: active
                ? const Color(0x14F4B73A)
                : (_hover ? Colors.white.withValues(alpha: 0.08) : Colors.transparent),
            border: Border.all(color: active ? C.gold500 : Colors.transparent, width: 1.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(widget.label,
                  style: sans(15.5, color: active ? C.gold300 : Colors.white, weight: FontWeight.w700, height: 1.2)),
              if (widget.chevron) ...[
                const SizedBox(width: 4),
                Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: active ? C.gold300 : Colors.white),
              ],
              if (widget.external) ...[
                const SizedBox(width: 4),
                const Icon(Icons.north_east_rounded, size: 14, color: Color(0xFF9DF2E8)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MegaMenu extends StatelessWidget {
  const _MegaMenu({required this.onPick});
  final void Function(String route) onPick;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 960,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final c in AppData.categories)
                SizedBox(
                  width: 304,
                  child: InkWell(
                    onTap: () => onPick('/services/${c.id}'),
                    borderRadius: BorderRadius.circular(12),
                    hoverColor: toneOf(c.tone).pastel,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(c.image, width: 68, height: 42, fit: BoxFit.cover),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(c.short, style: sans(14.5, color: C.ink, weight: FontWeight.w800, height: 1.25)),
                                Text('${c.count} services', style: sans(12.5, color: C.muted, weight: FontWeight.w700)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const Divider(height: 26, color: C.line),
          Row(
            children: [
              Expanded(
                  child: Text('Not sure where your need fits? Ask us.',
                      style: sans(14.5, color: C.muted, weight: FontWeight.w700))),
              TextButton(
                onPressed: () => onPick('/services'),
                child: Text('Browse all ${AppData.totalServices} services →',
                    style: sans(14.5, color: C.violet600, weight: FontWeight.w800)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Slide-in menu for phones and tablets.
class MobileMenu extends StatelessWidget {
  const MobileMenu({super.key});

  @override
  Widget build(BuildContext context) {
    void pick(String route) {
      Navigator.of(context).pop();
      go(context, route);
    }

    Widget item(String label, String sub, VoidCallback onTap) => InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.white.withValues(alpha: 0.14)))),
            child: Row(
              children: [
                Expanded(child: Text(label, style: serif(24, color: Colors.white))),
                Text(sub, style: sans(13, color: C.gold300, weight: FontWeight.w800)),
              ],
            ),
          ),
        );

    return Drawer(
      width: 340,
      backgroundColor: C.navy900,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
          children: [
            Row(
              children: [
                const Expanded(child: Brand(compact: true)),
                IconButton(
                  tooltip: 'Close menu',
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 14),
            item('Home', '', () => pick('/')),
            item('Services', '${AppData.totalServices}', () => pick('/services')),
            item('Our Team', '& Network', () => pick('/team')),
            item('Blogs', 'News · Podcasts', () => pick('/blogs')),
            item('CraftWizHub', 'Sister concern ↗', () {
              Navigator.of(context).pop();
              openUrl(SiteConfig.craftWizHubUrl);
            }),
            item('Contact Us', '', () => pick('/contact')),
            const SizedBox(height: 24),
            FkButton(
              label: 'Book Consultation',
              icon: Icons.calendar_month_rounded,
              expand: true,
              onPressed: () {
                Navigator.of(context).pop();
                goContact(context);
              },
            ),
            const SizedBox(height: 12),
            FkButton(
              label: 'Talk to an Expert',
              icon: Icons.headset_mic_outlined,
              kind: BtnKind.outline,
              expand: true,
              onPressed: () {
                Navigator.of(context).pop();
                goContact(context, callback: true);
              },
            ),
          ],
        ),
      ),
    );
  }
}
