import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

import '../config.dart';
import '../data/app_data.dart';
import '../data/nav.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// Contact intro + enquiry form (sends to Google Sheets) + contact details.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key, this.prefill, this.showTitle = true});
  final ContactPrefill? prefill;
  final bool showTitle;

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    final intro = _Intro(showTitle: showTitle);
    final form = ContactForm(prefill: prefill);
    const info = _InfoColumn();
    if (w >= 1180) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 8, child: intro),
          const SizedBox(width: 32),
          Expanded(flex: 14, child: form),
          const SizedBox(width: 32),
          const Expanded(flex: 10, child: info),
        ],
      );
    }
    if (w >= 820) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Expanded(flex: 8, child: intro), const SizedBox(width: 28), Expanded(flex: 14, child: form)],
          ),
          const SizedBox(height: 28),
          info,
        ],
      );
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [intro, form, const SizedBox(height: 24), info]);
  }
}

class _Intro extends StatelessWidget {
  const _Intro({required this.showTitle});
  final bool showTitle;

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle) const SideTitle('Contact Us'),
        Text('Have a query or need expert advice? Get in touch with our team. We\'ll be happy to assist you.',
            style: sans(17, weight: FontWeight.w500, height: 1.6)),
        if (w >= 820) ...[const SizedBox(height: 28), const _ContactIllustration()],
        const SizedBox(height: 20),
      ],
    );
  }
}

/// Glossy icon cluster on a platform: mail, chat and phone.
class _ContactIllustration extends StatelessWidget {
  const _ContactIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210,
      width: 280,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 10,
            right: 10,
            bottom: 6,
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.elliptical(140, 20)),
                gradient: const RadialGradient(colors: [Colors.white, Color(0xFFC7D2FE)]),
                border: Border.all(color: C.violet300),
                boxShadow: const [BoxShadow(color: Color(0x55A5B4FC), blurRadius: 24, offset: Offset(0, 10))],
              ),
            ),
          ),
          Positioned(left: 40, top: 46, child: Ico3D(icon: Icons.mail_rounded, tone: toneOf('blue'), size: 118)),
          Positioned(right: 18, top: 0, child: Ico3D(icon: Icons.chat_bubble_rounded, tone: toneOf('lav'), size: 74)),
          Positioned(right: 54, bottom: 26, child: Ico3D(icon: Icons.phone_in_talk_rounded, tone: toneOf('gold'), size: 58)),
        ],
      ),
    );
  }
}

class _InfoColumn extends StatelessWidget {
  const _InfoColumn();

  @override
  Widget build(BuildContext context) {
    final w = screenWidth(context);
    final cards = <Widget>[
      _InfoCard(icon: Icons.mail_outline_rounded, label: 'Email', value: SiteConfig.email,
          onTap: () => openUrl('mailto:${SiteConfig.email}')),
      _InfoCard(icon: Icons.phone_outlined, label: 'Phone', value: SiteConfig.phone,
          onTap: () => openUrl('tel:${SiteConfig.phoneDigits}')),
      _InfoCard(icon: Icons.location_on_outlined, label: 'Office Address', value: SiteConfig.address,
          linkLabel: 'Get directions ↗', onTap: () => openUrl(SiteConfig.mapsUrl)),
      const _InfoCard(icon: Icons.schedule_rounded, label: 'Office Hours', value: SiteConfig.hours),
    ];
    if (w >= 820 && w < 1180) {
      return LayoutBuilder(builder: (context, c) {
        final iw = (c.maxWidth - 14) / 2;
        return Wrap(spacing: 14, runSpacing: 14, children: [for (final card in cards) SizedBox(width: iw, child: card)]);
      });
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [for (final card in cards) Padding(padding: const EdgeInsets.only(bottom: 14), child: card)],
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.icon, required this.label, required this.value, this.onTap, this.linkLabel});
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;
  final String? linkLabel;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: C.line),
            boxShadow: const [BoxShadow(color: Color(0x1F34268C), blurRadius: 24, offset: Offset(0, 12), spreadRadius: -16)],
          ),
          child: Row(
            children: [
              Ico3D(icon: icon, tone: toneOf('lav'), size: 48, flat: true),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: sans(15.5, color: C.ink, weight: FontWeight.w900)),
                    const SizedBox(height: 2),
                    Text(value, style: sans(15, color: C.text, weight: FontWeight.w600, height: 1.4)),
                    if (linkLabel != null) ...[
                      const SizedBox(height: 4),
                      Text(linkLabel!, style: sans(13.5, color: C.violet600, weight: FontWeight.w900)),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Enquiry form. Posts JSON as plain text so Google Apps Script accepts it without a CORS pre-check.
class ContactForm extends StatefulWidget {
  const ContactForm({super.key, this.prefill});
  final ContactPrefill? prefill;

  @override
  State<ContactForm> createState() => _ContactFormState();
}

enum _Stage { editing, sent, ready, failed }

class _ContactFormState extends State<ContactForm> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _query = TextEditingController();
  final _phoneFocus = FocusNode();
  String? _service;
  final Map<String, String?> _errors = {};
  bool _sending = false;
  _Stage _stage = _Stage.editing;
  String _ref = '';
  String _summary = '';
  String _kind = 'Query';

  @override
  void initState() {
    super.initState();
    final p = widget.prefill;
    if (p != null) {
      if (p.categoryId != null && AppData.category(p.categoryId) != null) _service = p.categoryId;
      if (p.categoryId == 'multiple') _service = 'multiple';
      if (p.message != null && p.message!.isNotEmpty) _query.text = p.message!;
      if (p.callback && _query.text.isEmpty) _query.text = 'Please call me back to discuss my requirement.';
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _query.dispose();
    _phoneFocus.dispose();
    super.dispose();
  }

  bool _validate(bool callback) {
    final errors = <String, String?>{};
    if (_name.text.trim().length < 2) errors['name'] = 'Enter your name.';
    final digits = _phone.text.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 10 || digits.length > 13) errors['phone'] = 'Enter a 10-digit mobile number.';
    if (!callback) {
      if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$').hasMatch(_email.text.trim())) {
        errors['email'] = 'Enter an email address like name@company.com.';
      }
      if (_service == null) errors['service'] = 'Choose the service you need, or pick Multiple services.';
      if (_query.text.trim().length < 10) errors['query'] = 'Tell us a little about your requirement.';
    }
    setState(() {
      _errors
        ..clear()
        ..addAll(errors);
    });
    return errors.isEmpty;
  }

  String _newRef() {
    final now = DateTime.now();
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final r = math.Random();
    final code = String.fromCharCodes(List.generate(4, (_) => chars.codeUnitAt(r.nextInt(chars.length))));
    String two(int n) => n.toString().padLeft(2, '0');
    return 'FK-${two(now.year % 100)}${two(now.month)}${two(now.day)}-$code';
  }

  Future<void> _send(bool callback) async {
    if (_sending || !_validate(callback)) return;
    final cat = AppData.category(_service);
    final serviceName = cat?.name ?? (_service == 'multiple' ? 'Multiple services or not sure' : '');
    final ref = _newRef();
    final kind = callback ? 'Callback request' : 'Query';
    final data = <String, String>{
      'type': kind,
      'website': '',
      'page': Uri.base.host.isEmpty ? 'Website' : '${Uri.base.host}${Uri.base.path}',
      'name': _name.text.trim(),
      'email': _email.text.trim(),
      'phone': _phone.text.trim(),
      'service': serviceName,
      'query': _query.text.trim(),
      'reference': ref,
      'submittedAt': DateTime.now().toUtc().toIso8601String(),
    };
    final summary = [
      'Reference: $ref',
      'Request: $kind',
      'Name: ${data['name']}',
      if (data['email']!.isNotEmpty) 'Email: ${data['email']}',
      'Phone: ${data['phone']}',
      if (serviceName.isNotEmpty) 'Service: $serviceName',
      if (data['query']!.isNotEmpty) '\nQuery:\n${data['query']}',
    ].join('\n');

    if (SiteConfig.formEndpoint.isEmpty) {
      setState(() {
        _ref = ref;
        _summary = summary;
        _kind = kind;
        _stage = _Stage.ready;
      });
      return;
    }
    setState(() => _sending = true);
    var stage = _Stage.sent;
    try {
      final res = await http.post(Uri.parse(SiteConfig.formEndpoint), body: jsonEncode(data));
      if (res.statusCode < 200 || res.statusCode >= 300) throw Exception('HTTP ${res.statusCode}');
      if (SiteConfig.formEndpoint.contains('script.google.com')) {
        Object? decoded;
        try {
          decoded = jsonDecode(res.body);
        } on FormatException {
          decoded = null;
        }
        if (decoded is Map && decoded['ok'] == false) throw Exception('Rejected');
      }
    } catch (_) {
      stage = _Stage.failed;
    }
    if (!mounted) return;
    setState(() {
      _sending = false;
      _ref = ref;
      _summary = summary;
      _kind = kind;
      _stage = stage;
    });
  }

  void _reset() {
    setState(() {
      _name.clear();
      _email.clear();
      _phone.clear();
      _query.clear();
      _service = null;
      _errors.clear();
      _stage = _Stage.editing;
    });
  }

  InputDecoration _deco(String hint, IconData icon, String key) => InputDecoration(
        hintText: hint,
        hintStyle: sans(15.5, color: const Color(0xFF7C80A6), weight: FontWeight.w600),
        prefixIcon: Icon(icon, color: const Color(0xFF4B4F82), size: 21),
        filled: true,
        fillColor: C.fieldFill,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        errorText: _errors[key],
        errorStyle: sans(13, color: const Color(0xFFC2185B), weight: FontWeight.w700),
        errorMaxLines: 2,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: C.fieldBorder, width: 1.5)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: C.fieldBorder, width: 1.5)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: C.violet500, width: 2)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFD6336C), width: 1.5)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFD6336C), width: 2)),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: C.line),
        boxShadow: const [BoxShadow(color: Color(0x3334268C), blurRadius: 60, offset: Offset(0, 30), spreadRadius: -36)],
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        child: _stage == _Stage.editing ? _buildForm(context) : _buildDone(context),
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    final w = screenWidth(context);
    final style = sans(16, color: C.ink, weight: FontWeight.w600);
    final name = TextField(controller: _name, style: style, textInputAction: TextInputAction.next,
        autofillHints: const [AutofillHints.name], decoration: _deco('Name *', Icons.person_outline_rounded, 'name'));
    final email = TextField(controller: _email, style: style, keyboardType: TextInputType.emailAddress,
        textInputAction: TextInputAction.next, autofillHints: const [AutofillHints.email],
        decoration: _deco('Email *', Icons.mail_outline_rounded, 'email'));
    final phone = TextField(controller: _phone, focusNode: _phoneFocus, style: style, keyboardType: TextInputType.phone,
        textInputAction: TextInputAction.next, autofillHints: const [AutofillHints.telephoneNumber],
        decoration: _deco('Phone *', Icons.phone_outlined, 'phone'));
    final service = DropdownButtonFormField<String>(
      // ignore: deprecated_member_use
      value: _service,
      isExpanded: true,
      style: style,
      borderRadius: BorderRadius.circular(14),
      decoration: _deco('Service Required *', Icons.layers_outlined, 'service'),
      items: [
        for (final c in AppData.categories)
          DropdownMenuItem<String>(value: c.id, child: Text(c.short, overflow: TextOverflow.ellipsis)),
        const DropdownMenuItem<String>(value: 'multiple', child: Text('Multiple services or not sure')),
      ],
      onChanged: (v) => setState(() => _service = v),
    );
    final query = TextField(controller: _query, style: style, minLines: 4, maxLines: 8, maxLength: 1500,
        decoration: _deco('Query / Message *', Icons.chat_bubble_outline_rounded, 'query'));
    final twoCol = w >= 600;
    Widget pair(Widget a, Widget b) => twoCol
        ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: a), const SizedBox(width: 14), Expanded(child: b)])
        : Column(children: [a, const SizedBox(height: 14), b]);
    return Column(
      key: const ValueKey('form'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        pair(name, email),
        const SizedBox(height: 14),
        pair(phone, service),
        const SizedBox(height: 14),
        query,
        const SizedBox(height: 10),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 12,
          runSpacing: 12,
          children: [
            FkButton(
              label: _sending ? 'Sending…' : 'Submit Query',
              icon: Icons.send_rounded,
              onPressed: _sending ? null : () => _send(false),
            ),
            FkButton(
              label: 'Request Callback',
              icon: Icons.phone_callback_outlined,
              kind: BtnKind.violet,
              onPressed: _sending ? null : () => _send(true),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text('We use your details only to respond to this query.',
            textAlign: TextAlign.center, style: sans(13.5, color: C.muted, weight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildDone(BuildContext context) {
    final first = _name.text.trim().split(' ').first;
    final callback = _kind == 'Callback request';
    final sent = _stage == _Stage.sent;
    final heading = sent
        ? (callback ? 'Thank you, $first. We\'ll call you back.' : 'Thank you, $first. We have your query.')
        : (callback ? 'Your callback request is ready to send.' : 'Your query is ready to send.');
    final note = sent
        ? 'A specialist will contact you shortly. Keep the reference number for follow-ups.'
        : 'Copy the summary below and send it to us. Quote the reference number in any follow-up.';
    return Column(
      key: const ValueKey('done'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Ico3D(icon: Icons.check_rounded, tone: toneOf('mint'), size: 58, flat: true),
        const SizedBox(height: 14),
        Text('Reference $_ref', style: sans(14, color: C.violet600, weight: FontWeight.w900, spacing: 0.5)),
        const SizedBox(height: 6),
        Text(heading, style: serif(24)),
        const SizedBox(height: 8),
        if (_stage == _Stage.failed)
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFFFF1F5), borderRadius: BorderRadius.circular(12)),
            child: Text(
                'We couldn\'t send this automatically just now. Please copy it below and send it to us, or call ${SiteConfig.phone}.',
                style: sans(14.5, color: const Color(0xFF9D1450), weight: FontWeight.w700)),
          ),
        Text(note, style: sans(15, color: C.muted, weight: FontWeight.w500)),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: C.bg, borderRadius: BorderRadius.circular(14)),
          child: SelectableText(_summary, style: sans(14, color: C.ink, weight: FontWeight.w600, height: 1.6)),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            if (!sent)
              FkButton(
                label: 'Copy',
                icon: Icons.copy_rounded,
                kind: BtnKind.navy,
                compact: true,
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: _summary));
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Copied')));
                },
              ),
            if (!sent)
              FkButton(
                label: 'Email it',
                icon: Icons.mail_outline_rounded,
                kind: BtnKind.violet,
                compact: true,
                onPressed: () => openUrl(
                    'mailto:${SiteConfig.email}?subject=${Uri.encodeComponent('${_kind} $_ref')}&body=${Uri.encodeComponent(_summary)}'),
              ),
            if (!sent && SiteConfig.whatsapp.isNotEmpty)
              FkButton(
                label: 'Send on WhatsApp',
                icon: Icons.chat_rounded,
                kind: BtnKind.violet,
                compact: true,
                onPressed: () => openUrl('https://wa.me/${SiteConfig.whatsapp}?text=${Uri.encodeComponent(_summary)}'),
              ),
            FkButton(label: 'New query', kind: BtnKind.violet, compact: true, onPressed: _reset),
          ],
        ),
      ],
    );
  }
}
