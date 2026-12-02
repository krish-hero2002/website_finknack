class Deadline {
  const Deadline(this.date, this.title, this.code, this.days);
  final DateTime date;
  final String title;
  final String code;
  final int days;
}

const List<String> _monthsLong = [
  'January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December'
];

/// Indicative statutory due dates for India: recurring monthly dates plus notified annual dates.
List<Deadline> upcomingDeadlines(DateTime now, {int count = 6}) {
  final today = DateTime(now.year, now.month, now.day);
  final raw = <List<Object>>[];
  for (var k = 0; k < 5; k++) {
    final m0 = now.month - 1 + k;
    final y = now.year + m0 ~/ 12;
    final m = m0 % 12 + 1;
    final prev = _monthsLong[(m + 10) % 12];
    raw.add([DateTime(y, m, m == 4 ? 30 : 7), 'TDS and TCS deposit for $prev', 'TDS']);
    raw.add([DateTime(y, m, 11), 'GSTR-1 for $prev', 'GSTR-1']);
    raw.add([DateTime(y, m, 15), 'PF and ESI contributions for $prev', 'PF · ESI']);
    raw.add([DateTime(y, m, 20), 'GSTR-3B for $prev', 'GSTR-3B']);
  }
  raw.addAll([
    [DateTime(2026, 12, 15), 'Advance tax, third instalment', 'Advance tax'],
    [DateTime(2026, 12, 31), 'GST annual return and reconciliation, FY 2025-26', 'GSTR-9 · 9C'],
    [DateTime(2026, 12, 31), 'Financial statements, FY 2025-26 (extended by MCA)', 'AOC-4'],
    [DateTime(2027, 1, 31), 'Annual return, FY 2025-26 (extended by MCA)', 'MGT-7'],
    [DateTime(2027, 1, 31), 'Quarterly TDS return, Oct to Dec', '24Q · 26Q'],
    [DateTime(2027, 3, 15), 'Advance tax, final instalment', 'Advance tax'],
    [DateTime(2027, 5, 30), 'LLP annual return, FY 2026-27', 'LLP Form 11'],
    [DateTime(2027, 5, 31), 'Quarterly TDS return, Jan to Mar', '24Q · 26Q'],
  ]);
  final list = raw
      .where((r) => !(r[0] as DateTime).isBefore(today))
      .map((r) => Deadline(r[0] as DateTime, r[1] as String, r[2] as String, (r[0] as DateTime).difference(today).inDays))
      .toList()
    ..sort((a, b) => a.date.compareTo(b.date));
  return list.take(count).toList();
}

String relativeDays(int n) => n == 0 ? 'Today' : (n == 1 ? 'Tomorrow' : 'In $n days');
