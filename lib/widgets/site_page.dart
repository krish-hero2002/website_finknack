import 'package:flutter/material.dart';

import '../config.dart';
import '../data/nav.dart';
import '../theme.dart';
import 'footer.dart';
import 'header.dart';

/// Common page frame: scrolling content + footer, fixed header on top, mobile menu drawer.
class SitePage extends StatelessWidget {
  const SitePage({super.key, required this.current, required this.children, this.controller});
  final String current;
  final List<Widget> children;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: C.bg,
      endDrawer: const MobileMenu(),
      floatingActionButton: SiteConfig.whatsapp.isEmpty
          ? null
          : FloatingActionButton(
              tooltip: 'Chat on WhatsApp',
              backgroundColor: const Color(0xFF1FA855),
              foregroundColor: Colors.white,
              onPressed: () => openUrl('https://wa.me/${SiteConfig.whatsapp}'),
              child: const Icon(Icons.chat_rounded),
            ),
      body: Stack(
        children: [
          Positioned.fill(
            child: SelectionArea(
              child: SingleChildScrollView(
                controller: controller,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [...children, const SiteFooter()],
                ),
              ),
            ),
          ),
          Positioned(top: 0, left: 0, right: 0, child: SiteHeader(current: current)),
        ],
      ),
    );
  }
}
