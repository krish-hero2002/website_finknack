class TeamMember {
  const TeamMember({required this.name, required this.role, required this.practices, this.group = '', this.tone = 'blue', this.cta = 'Consult'});
  final String name;
  final String role;
  final List<String> practices; // category ids
  final String group;
  final String tone;
  final String cta;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    return parts.map((p) => p.isEmpty ? '' : p[0]).join().toUpperCase().substring(0, parts.length > 1 ? 2 : 1);
  }
}

const List<TeamMember> kPartners = [
  TeamMember(name: 'Sai Krishna', role: 'Designated Partner & Founder', practices: [], tone: 'gold', cta: 'Book a consultation'),
  TeamMember(name: 'Srinivas', role: 'Designated Partner & GST Expert', practices: ['taxation'], tone: 'lav', cta: 'Consult on GST'),
];

const List<TeamMember> kNetwork = [
  TeamMember(name: 'Yogita', role: 'Company Secretary', practices: ['compliances'], group: 'law'),
  TeamMember(name: 'Sravan', role: 'Chartered Accountant', practices: ['accounting', 'taxation'], group: 'audit'),
  TeamMember(name: 'Rupaswi', role: 'Chartered Accountant', practices: ['accounting', 'taxation'], group: 'audit'),
  TeamMember(name: 'Sai Kiran', role: 'Certified Fraud Examiner', practices: ['accounting'], group: 'audit'),
  TeamMember(name: 'Vishnu', role: 'Intellectual Property Advocate', practices: ['ip'], group: 'legal'),
  TeamMember(name: 'Srinivas', role: 'Advocate, Civil & Criminal', practices: ['legal'], group: 'legal'),
  TeamMember(name: 'Harika', role: 'Cost & Management Accountant', practices: ['accounting'], group: 'audit'),
  TeamMember(
      name: 'Pranali',
      role: 'AMFI Registered Mutual Fund Distributor & Qualified Personal Finance Professional',
      practices: ['financial-planning'],
      group: 'wealth'),
  TeamMember(name: 'Prakash', role: 'IT, Software & AI Expert', practices: ['technology'], group: 'tech'),
  TeamMember(name: 'Sandeep', role: 'Income Tax Return Filing', practices: ['taxation'], group: 'tax'),
  TeamMember(name: 'Asim Thakur', role: 'Income Tax Notice Handling', practices: ['taxation'], group: 'tax'),
  TeamMember(name: 'Viswajith', role: 'Customs', practices: ['export-import'], group: 'trade'),
];

const List<List<String>> kTeamGroups = [
  ['all', 'All'],
  ['tax', 'Income Tax & GST'],
  ['audit', 'Audit & Accounts'],
  ['law', 'Company Law'],
  ['legal', 'Legal & IP'],
  ['wealth', 'Wealth'],
  ['tech', 'Technology'],
  ['trade', 'Customs & Trade'],
];
