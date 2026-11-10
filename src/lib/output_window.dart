import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:screen_retriever/screen_retriever.dart';
import 'package:window_manager/window_manager.dart';

import 'model.dart';
import 'output_link.dart';
import 'slide_view.dart';

/// The audience window. It only draws what the controller sends.
///
/// Keys here are forwarded to the controller, so the arrow keys work no matter
/// which window has focus. Double-click or F toggles fullscreen.
class OutputApp extends StatelessWidget {
  const OutputApp({super.key, required this.port, required this.token});
  final int port;
  final String token;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Slides Output',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, brightness: Brightness.dark),
      home: _OutputPage(port: port, token: token),
    );
  }
}

class _OutputPage extends StatefulWidget {
  const _OutputPage({required this.port, required this.token});
  final int port;
  final String token;

  @override
  State<_OutputPage> createState() => _OutputPageState();
}

class _OutputPageState extends State<_OutputPage> {
  WebSocket? _ws;
  Slide? _slide;
  bool _blank = false;
  bool _full = false;

  @override
  void initState() {
    super.initState();
    windowManager.setTitle('Slides Output');
    _place();
    _connect();
  }

  /// Moves to the monitor the presenter chose and, if asked, goes fullscreen
  /// there. Wayland compositors ignore client-side positions; on those the
  /// window lands wherever the compositor puts it (a window rule on the title
  /// "Slides Output" fixes that).
  Future<void> _place() async {
    final id = Platform.environment[kOutputDisplayEnv];
    if (id != null) {
      try {
        final d = (await screenRetriever.getAllDisplays()).firstWhere((d) => d.id == id);
        final p = d.visiblePosition ?? Offset.zero;
        final s = d.visibleSize ?? d.size;
        await windowManager.setSize(Size(s.width * 0.8, s.height * 0.8));
        await windowManager.setPosition(Offset(p.dx + s.width * 0.1, p.dy + s.height * 0.1));
      } catch (_) {}
    }
    if (Platform.environment[kOutputFullscreenEnv] == '1') {
      // Fullscreen binds to the monitor the window is on, so let the move land first.
      await Future<void>.delayed(const Duration(milliseconds: 200));
      if (mounted) await _setFullscreen(true);
    }
  }

  Future<void> _connect() async {
    for (var attempt = 0; attempt < 20; attempt++) {
      try {
        final ws = await WebSocket.connect('ws://127.0.0.1:${widget.port}/?token=${widget.token}');
        _ws = ws;
        ws.listen(_onData, onDone: _gone, onError: (_) => _gone());
        return;
      } catch (_) {
        await Future<void>.delayed(const Duration(milliseconds: 250));
      }
    }
    _gone();
  }

  // The controller is gone: nothing left to show.
  void _gone() => exit(0);

  void _send(Map<String, dynamic> m) => _ws?.add(jsonEncode(m));

  Future<void> _setFullscreen(bool on) async {
    await windowManager.setFullScreen(on);
    if (!mounted) return;
    setState(() => _full = on);
    _send({'t': 'state', 'fullscreen': on});
  }

  void _onData(dynamic data) {
    final m = jsonDecode(data as String) as Map<String, dynamic>;
    switch (m['t']) {
      case 'slide':
        setState(() => _slide = Slide.fromJson(m['slide'] as Map<String, dynamic>));
      case 'blank':
        setState(() => _blank = m['on'] == true);
      case 'fullscreen':
        _setFullscreen(m['on'] == true);
      case 'quit':
        exit(0);
    }
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent e) {
    if (e is KeyUpEvent) return KeyEventResult.ignored;
    final k = e.logicalKey;
    if (k == LogicalKeyboardKey.arrowRight ||
        k == LogicalKeyboardKey.arrowDown ||
        k == LogicalKeyboardKey.space ||
        k == LogicalKeyboardKey.pageDown ||
        k == LogicalKeyboardKey.enter) {
      _send({'t': 'key', 'k': 'next'});
    } else if (k == LogicalKeyboardKey.arrowLeft ||
        k == LogicalKeyboardKey.arrowUp ||
        k == LogicalKeyboardKey.pageUp ||
        k == LogicalKeyboardKey.backspace) {
      _send({'t': 'key', 'k': 'prev'});
    } else if (k == LogicalKeyboardKey.keyB) {
      _send({'t': 'key', 'k': 'blank'});
    } else if (k == LogicalKeyboardKey.keyF || k == LogicalKeyboardKey.f11) {
      _setFullscreen(!_full);
    } else if (k == LogicalKeyboardKey.escape) {
      if (_full) _setFullscreen(false);
    } else {
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slide;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Focus(
        autofocus: true,
        onKeyEvent: _onKey,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onDoubleTap: () => _setFullscreen(!_full),
          child: MouseRegion(
            cursor: _full ? SystemMouseCursors.none : MouseCursor.defer,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 350),
                  child: slide == null
                      ? const Center(
                          key: ValueKey('waiting'),
                          child: Text('Waiting for the presenter\u2026',
                              style: TextStyle(color: Colors.white24)),
                        )
                      : KeyedSubtree(
                          key: ValueKey(slide.id),
                          child: Center(child: SlideView(slide)),
                        ),
                ),
                IgnorePointer(
                  child: AnimatedOpacity(
                    opacity: _blank ? 1 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: const ColoredBox(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
