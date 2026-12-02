import 'dart:ui_web' as ui_web;

import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

const String _viewType = 'fk-hero-3d';
bool _registered = false;

/// Registers the 3D globe scene (web/hero/index.html, three.js) as an embeddable view.
void registerHero3dView() {
  if (_registered) return;
  _registered = true;
  ui_web.platformViewRegistry.registerViewFactory(_viewType, (int viewId) {
    final frame = web.HTMLIFrameElement();
    frame.src = 'hero/index.html';
    frame.setAttribute('title', 'FIN-KNACK 3D globe');
    frame.setAttribute('allowtransparency', 'true');
    frame.setAttribute('loading', 'eager');
    frame.style.setProperty('border', 'none');
    frame.style.setProperty('width', '100%');
    frame.style.setProperty('height', '100%');
    frame.style.setProperty('background', 'transparent');
    return frame;
  });
}

/// The animated globe, rings, coins and floating tiles shown in the home hero.
class Hero3D extends StatelessWidget {
  const Hero3D({super.key, required this.height});
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height, child: const HtmlElementView(viewType: _viewType));
  }
}
