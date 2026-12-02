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
  TeamMember(name: 'Srinivas.DA', role: 'Designated Partner & GST Expert', practices: ['taxation'], tone: 'lav', cta: 'Consult on GST'),
];

const List<TeamMember> kNetwork = [
  TeamMember(name: 'Yogita', role: 'Company Secretary', practices: ['compliances'], group: 'law'),
  TeamMember(name: 'Sravan', role: 'Chartered Accountant', practices: ['accounting', 'taxation'], group: 'audit'),
  TeamMember(name: 'Rupaswi', role: 'Chartered Accountant', practices: ['accounting', 'taxation'], group: 'audit'),
  TeamMember(name: 'Sai Kiran', role: 'Certified Fraud Examiner', practices: ['accounting'], group: 'audit'),
  TeamMember(name: 'Raja Sekhar', role: 'US Tax and Accounting Expert', practices: ['accounting'], group: 'audit'),
  TeamMember(name: 'Vishnu', role: 'Intellectual Property Advocate', practices: ['ip'], group: 'legal'),
  TeamMember(name: 'Srinivas', role: 'Advocate, Civil & Criminal', practices: ['legal'], group: 'legal'),
  TeamMember(name: 'Harika', role: 'Cost & Management Accountant', practices: ['accounting'], group: 'audit'),
  TeamMember(name: 'Manasa', role: 'Compliance and ERP Specialist', practices: ['compliances'], group: 'finance'),
  TeamMember(
      name: 'Pranali',
      role: 'AMFI Registered Mutual Fund Distributor & Qualified Personal Finance Professional',
      practices: ['financial-planning'],
      group: 'wealth'),
  TeamMember(name: 'Prakash', role: 'IT, Software & AI Expert', practices: ['technology'], group: 'tech'),
  TeamMember(name: 'Radhika', role: 'IT & Software Team', practices: ['technology'], group: 'tech'),
  TeamMember(name: 'Uday Teja', role: 'IT & Software Team', practices: ['technology'], group: 'tech'),
  TeamMember(name: 'Sandeep', role: 'Income Tax Return Filing', practices: ['taxation'], group: 'tax'),
  TeamMember(name: 'Durga ram', role: 'Income Tax Notice Handling', practices: ['taxation'], group: 'tax'),
  TeamMember(name: 'Viswajith', role: 'Customs', practices: ['export-import'], group: 'trade'),
  TeamMember(name: 'Ariga Akhil', role: 'Junior Accountant', practices: ['export-import'], group: 'audit'),
  // TeamMember(name: 'Jadhav', role: 'Food & cefeteria', practices: ['Food-court'], group: 'trade'),
  // TeamMember(name: 'Ravi', role: 'Food & cefeteria', practices: ['Food-court'], group: 'trade'),

  TeamMember(name: 'Jadhav', role: 'Food & Cefeteria', practices: ['food-court'], group: 'cant'),
];

const List<List<String>> kTeamGroups = [
  ['all', 'All'],
  ['tax', 'Income Tax & GST'],
  ['audit', 'Audit & Accounts'],
  ['law', 'Company Law'],
  ['finance', 'Compliance & ERP'],
  ['legal', 'Legal & IP'],
  ['wealth', 'Wealth'],
  ['tech', 'Technology'],
  ['trade', 'Customs & Trade'],
  ['cant', 'Canteen'],
  // ['compliances', 'Compliances'],
  // ['accounting', 'Accounting'],
  // ['taxation', 'Taxation'],
  // ['ip', 'Intellectual Property'],
  // ['financial-planning', 'Financial Planning'],
  // ['technology', 'Technology'],
  // ['export-import', 'Export & Import'],
];
