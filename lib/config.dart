/// Site settings. Edit these values to change contact details everywhere on the site.
class SiteConfig {
  static const String firmName = 'FIN-KNACK ADVISORS LLP';
  static const String tagline = 'Multi-Domain Advisory, Compliance & Growth Partner';

  static const String email = 'krish.ca4you@gmail.com';
  static const String phone = '+91 79811 42390';
  static const String address =
      '7-54-13/2, Balasaraswathi Nagar, Old Malkajgiri, Hyderabad 500047, Telangana';
  static const String hours = 'Mon – Sat: 9:30 AM – 6:30 PM (Sunday: by appointment)';

  /// WhatsApp number with country code, digits only (e.g. '917981142390').
  /// Leave empty to hide the WhatsApp button.
  static const String whatsapp = '';

  /// Google Sheets web app URL (ends in /exec) from google-sheets-script.gs.
  /// Every query and callback request becomes a row in the sheet.
  /// Leave empty and the form shows a summary the visitor can copy.
  static const String formEndpoint = '';

  static const String craftWizHubUrl = 'https://craftwizhub.space/';

  /// Social profile links. Empty ones show as inactive labels.
  static const Map<String, String> socials = {
    'LinkedIn': '',
    'YouTube': '',
    'Instagram': '',
    'Facebook': '',
  };

  static String get mapsUrl =>
      'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(address)}';
  static String get phoneDigits => phone.replaceAll(RegExp(r'[^0-9+]'), '');
}
