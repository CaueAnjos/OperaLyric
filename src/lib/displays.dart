import 'dart:ui';

import 'package:screen_retriever/screen_retriever.dart';
import 'package:window_manager/window_manager.dart';

import 'desktop.dart';

/// Connected monitors. Empty off desktop or when the platform cannot say.
Future<List<Display>> listDisplays() async {
  if (!isDesktop) return const [];
  try {
    return await screenRetriever.getAllDisplays();
  } catch (_) {
    return const [];
  }
}

Rect displayFrame(Display d) {
  final p = d.visiblePosition ?? Offset.zero;
  final s = d.visibleSize ?? d.size;
  return Rect.fromLTWH(p.dx, p.dy, s.width, s.height);
}

/// The monitor for the audience: the first one that is not the monitor this
/// window is on. Returns null when there is only one monitor.
Future<Display?> pickOutputDisplay(List<Display> displays) async {
  if (displays.length < 2) return null;
  Display? current;
  try {
    final center = (await windowManager.getBounds()).center;
    for (final d in displays) {
      if (displayFrame(d).contains(center)) {
        current = d;
        break;
      }
    }
  } catch (_) {}
  current ??= displays.first;
  return displays.firstWhere((d) => d.id != current!.id, orElse: () => displays.last);
}
