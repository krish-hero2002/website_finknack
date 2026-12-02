import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../data/nav.dart';
import '../sections/blogs_section.dart';
import '../sections/contact_section.dart';
import '../sections/deadlines_section.dart';
import '../sections/hero_section.dart';
import '../sections/services_grid.dart';
import '../widgets/common.dart';
import '../widgets/site_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SitePage(
      current: 'home',
      children: [
        const HomeHero(),
        Band(
          decoration: kSoftBand,
          top: 56,
          bottom: 56,
          child: Column(
            children: [
              SectionTitle('Our Services',
                  subtitle: '${AppData.totalServices} services across 18 practice areas. Choose an area to see everything inside it.'),
              const ServicesGrid(),
              const SizedBox(height: 30),
              FkButton(
                label: 'View all ${AppData.totalServices} services',
                kind: BtnKind.navy,
                trailing: Icons.arrow_forward_rounded,
                onPressed: () => go(context, '/services'),
              ),
            ],
          ),
        ),
        const Band(top: 8, bottom: 48, child: DeadlinesSection()),
        const Band(decoration: kSoftBand, top: 48, bottom: 56, child: BlogsAndSister()),
        const Band(top: 56, bottom: 64, child: ContactSection()),
      ],
    );
  }
}
