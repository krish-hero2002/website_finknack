import 'package:flutter/material.dart';

import '../data/nav.dart';
import '../sections/contact_section.dart';
import '../widgets/common.dart';
import '../widgets/site_page.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key, this.prefill});
  final ContactPrefill? prefill;

  @override
  Widget build(BuildContext context) {
    return SitePage(
      current: 'contact',
      children: [
        const PageHero(
          eyebrow: 'Contact Us',
          title: 'Tell us what',
          gold: 'you need.',
          subtitle: 'Ask about one service or describe the whole situation. The more you tell us, the more precise our answer.',
        ),
        Band(
          decoration: kSoftBand,
          top: 40,
          bottom: 64,
          child: ContactSection(prefill: prefill, showTitle: false),
        ),
      ],
    );
  }
}
