import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// What the contact form should be pre-filled with when opened from a button.
class ContactPrefill {
  const ContactPrefill({this.categoryId, this.message, this.callback = false});
  final String? categoryId;
  final String? message;
  final bool callback;
}

void go(BuildContext context, String route, {Object? args}) {
  Navigator.of(context).pushNamed(route, arguments: args);
}

void goContact(BuildContext context, {String? categoryId, String? message, bool callback = false}) {
  go(context, '/contact', args: ContactPrefill(categoryId: categoryId, message: message, callback: callback));
}

Future<void> openUrl(String url) async {
  final uri = Uri.parse(url);
  final external = uri.scheme == 'http' || uri.scheme == 'https';
  await launchUrl(uri, webOnlyWindowName: external ? '_blank' : '_self');
}
