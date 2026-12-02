import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

import 'data/app_data.dart';
import 'data/nav.dart';
import 'pages/blogs_page.dart';
import 'pages/contact_page.dart';
import 'pages/home_page.dart';
import 'pages/post_page.dart';
import 'pages/services_page.dart';
import 'pages/team_page.dart';
import 'theme.dart';
import 'widgets/hero3d.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();
  registerHero3dView();
  await AppData.load();
  runApp(const FinKnackApp());
}

class FinKnackApp extends StatelessWidget {
  const FinKnackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FIN-KNACK ADVISORS LLP',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      onGenerateRoute: generateRoute,
    );
  }
}

/// URLs: /, /services, /services/<area>, /team, /blogs, /blogs?topic=gst, /blogs/<post>, /contact
Route<dynamic> generateRoute(RouteSettings settings) {
  final uri = Uri.parse(settings.name ?? '/');
  final seg = uri.pathSegments.where((s) => s.isNotEmpty).toList();
  Widget page;
  if (seg.isEmpty) {
    page = const HomePage();
  } else {
    switch (seg.first) {
      case 'services':
        page = ServicesPage(key: ValueKey(settings.name), initialCategory: seg.length > 1 ? seg[1] : null);
        break;
      case 'team':
        page = const TeamPage();
        break;
      case 'blogs':
        page = seg.length > 1
            ? PostPage(postId: seg[1])
            : BlogsPage(key: ValueKey(settings.name), initialTopic: uri.queryParameters['topic']);
        break;
      case 'contact':
        final args = settings.arguments;
        page = ContactPage(prefill: args is ContactPrefill ? args : null);
        break;
      default:
        page = const HomePage();
    }
  }
  return PageRouteBuilder<dynamic>(
    settings: settings,
    transitionDuration: const Duration(milliseconds: 380),
    reverseTransitionDuration: const Duration(milliseconds: 260),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(begin: const Offset(0, 0.02), end: Offset.zero).animate(curved),
          child: child,
        ),
      );
    },
  );
}
