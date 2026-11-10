import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';

/// The output window is this same app started as a second process with these
/// environment variables set. It connects back over a loopback WebSocket, so
/// no native plugin or per-platform window code is needed.
const kOutputPortEnv = 'SLIDES_OUTPUT_PORT';
const kOutputTokenEnv = 'SLIDES_OUTPUT_TOKEN';

/// Id of the monitor the output window should open on, and whether it should
/// go fullscreen there by itself.
const kOutputDisplayEnv = 'SLIDES_OUTPUT_DISPLAY';
const kOutputFullscreenEnv = 'SLIDES_OUTPUT_FULLSCREEN';

/// Controller side of the two-window setup.
///
/// Messages are JSON maps with a type under `t`:
///   to output:   slide {slide}, blank {on}, fullscreen {on}, quit
///   from output: key {k: next|prev|blank|fullscreen|escape}, state {fullscreen}
class OutputLink extends ChangeNotifier {
  OutputLink({this.displayId, this.fullscreen = false});

  final String? displayId;
  final bool fullscreen;

  final String _token = List.generate(
    16,
    (_) => Random.secure().nextInt(256).toRadixString(16).padLeft(2, '0'),
  ).join();

  HttpServer? _server;
  WebSocket? _socket;
  Process? _process;
  bool _disposed = false;

  /// Last message of each replayable type, so a (re)opened output window
  /// immediately shows what is currently live.
  final Map<String, String> _replay = {};
  final StreamController<Map<String, dynamic>> _events = StreamController.broadcast();

  bool launching = false;
  String? error;

  bool get connected => _socket != null;
  Stream<Map<String, dynamic>> get events => _events.stream;

  /// Starts the local server and opens the output window.
  Future<void> start() async {
    if (_server != null) return;
    try {
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      _server = server;
      server.listen(_onRequest);
    } catch (e) {
      error = 'Could not start the local link: $e';
      notifyListeners();
      return;
    }
    await launch();
  }

  /// Opens the output window again (for example after it was closed).
  Future<void> launch() async {
    final server = _server;
    if (server == null || connected || launching || _disposed) return;
    launching = true;
    error = null;
    notifyListeners();
    try {
      final p = await Process.start(
        Platform.resolvedExecutable,
        const [],
        environment: {
          kOutputPortEnv: '${server.port}',
          kOutputTokenEnv: _token,
          if (displayId != null) kOutputDisplayEnv: displayId!,
          if (fullscreen) kOutputFullscreenEnv: '1',
        },
      );
      _process = p;
      p.stdout.drain<void>();
      p.stderr.drain<void>();
      p.exitCode.then((_) {
        if (!identical(_process, p)) return;
        _process = null;
        if (!connected && launching && !_disposed) {
          launching = false;
          error = 'The output window exited before it connected.';
          notifyListeners();
        }
      });
      Timer(const Duration(seconds: 15), () {
        if (!_disposed && !connected && launching) {
          launching = false;
          error = 'The output window did not connect.';
          notifyListeners();
        }
      });
    } catch (e) {
      launching = false;
      error = 'Could not start the output window: $e';
      notifyListeners();
    }
  }

  Future<void> _onRequest(HttpRequest req) async {
    final ok = req.uri.queryParameters['token'] == _token && WebSocketTransformer.isUpgradeRequest(req);
    if (!ok) {
      req.response.statusCode = HttpStatus.forbidden;
      await req.response.close();
      return;
    }
    final ws = await WebSocketTransformer.upgrade(req);
    _socket?.close();
    _socket = ws;
    launching = false;
    error = null;
    if (!_disposed) notifyListeners();
    for (final m in _replay.values) {
      ws.add(m);
    }
    ws.listen(
      (data) {
        try {
          final m = jsonDecode(data as String);
          if (m is Map<String, dynamic> && !_events.isClosed) _events.add(m);
        } catch (_) {}
      },
      onDone: () {
        if (identical(_socket, ws)) {
          _socket = null;
          if (!_disposed) notifyListeners();
        }
      },
      onError: (_) {},
    );
  }

  void send(Map<String, dynamic> msg) {
    final text = jsonEncode(msg);
    final type = msg['t'] as String;
    if (type == 'slide' || type == 'blank') _replay[type] = text;
    _socket?.add(text);
  }

  /// Closes the output window.
  void closeOutput() {
    _socket?.add(jsonEncode({'t': 'quit'}));
    _process?.kill();
  }

  @override
  void dispose() {
    _disposed = true;
    closeOutput();
    _socket?.close();
    _server?.close(force: true);
    _events.close();
    super.dispose();
  }
}
