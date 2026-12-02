import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../data/deadlines.dart';
import '../theme.dart';
import '../widgets/common.dart';

class DeadlinesSection extends StatelessWidget {
  const DeadlinesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = upcomingDeadlines(DateTime.now());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SideTitle('Upcoming Compliance Deadlines'),
        LayoutBuilder(
          builder: (context, c) {
            final w = c.maxWidth;
            if (w < 640) {
              return SizedBox(
                height: 196,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: items.length,
                  separatorBuilder: (context, i) => const SizedBox(width: 12),
                  itemBuilder: (context, i) => SizedBox(width: w * 0.78, child: _DeadlineCard(items[i])),
                ),
              );
            }
            final cols = w >= 1100 ? 6 : 3;
            const gap = 14.0;
            final itemW = (w - gap * (cols - 1)) / cols;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [for (final d in items) SizedBox(width: itemW, child: _DeadlineCard(d))],
            );
          },
        ),
        const SizedBox(height: 14),
        Text(
          'Indicative statutory due dates for India, including extensions notified by CBDT and MCA. Quarterly (QRMP) '
          'and state-specific dates differ, and authorities can extend any date, so confirm with us before relying on it.',
          style: sans(13.5, color: C.muted, weight: FontWeight.w500),
        ),
      ],
    );
  }
}

class _DeadlineCard extends StatelessWidget {
  const _DeadlineCard(this.d);
  final Deadline d;

  @override
  Widget build(BuildContext context) {
    final urgency = d.days <= 3 ? C.pink500 : (d.days <= 10 ? const Color(0xFFF59E0B) : C.teal500);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: C.line),
        boxShadow: const [BoxShadow(color: Color(0x2234268C), blurRadius: 24, offset: Offset(0, 12), spreadRadius: -14)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 58,
                height: 62,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF8B5CF6), Color(0xFF3F1FB0)],
                  ),
                  boxShadow: const [
                    BoxShadow(color: Color(0xFF2A137A), offset: Offset(0, 4)),
                    BoxShadow(color: Color(0x885B25C9), blurRadius: 16, offset: Offset(0, 10), spreadRadius: -8),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(d.date.day.toString().padLeft(2, '0'), style: serif(22, color: Colors.white, height: 1)),
                    const SizedBox(height: 2),
                    Text(kMonths[d.date.month - 1].toUpperCase(),
                        style: sans(11, color: Colors.white, weight: FontWeight.w900, height: 1, spacing: 0.8)),
                  ],
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: urgency.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: urgency.withValues(alpha: 0.35)),
                ),
                child: Text(relativeDays(d.days),
                    style: sans(12, color: Color.lerp(urgency, C.ink, 0.3)!, weight: FontWeight.w800, height: 1.2)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(d.title, maxLines: 3, overflow: TextOverflow.ellipsis, style: sans(14.5, color: C.ink, weight: FontWeight.w800, height: 1.32)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
            decoration: BoxDecoration(color: C.bg2, borderRadius: BorderRadius.circular(7)),
            child: Text(d.code, style: sans(12, color: C.indigo700, weight: FontWeight.w800)),
          ),
        ],
      ),
    );
  }
}
