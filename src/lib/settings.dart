import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'model.dart';

/// How a deck is presented.
enum PresentMode {
  /// Presenter view with two or more monitors, fullscreen here otherwise.
  auto,

  /// This window goes fullscreen (the original behaviour).
  single,

  /// A presenter view (controls, jump to slide) plus a separate output window
  /// for the projector.
  dual,
}

/// Where a Bible translation comes from: a bundled asset or a JSON file the
/// user imported.
class BibleSource {
  const BibleSource({required this.id, required this.name, required this.abbr, this.asset, this.path});

  final String id;
  final String name;

  /// Short label drawn on verse slides ("KJV").
  final String abbr;
  final String? asset;
  final String? path;

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'abbr': abbr, 'path': path};

  factory BibleSource.fromJson(Map<String, dynamic> j) => BibleSource(
        id: j['id'] as String,
        name: j['name'] as String,
        abbr: j['abbr'] as String? ?? (j['name'] as String),
        path: j['path'] as String?,
      );
}

const kBundledBibles = [
  BibleSource(
    id: 'kjv',
    name: 'King James Version',
    abbr: 'KJV',
    asset: 'assets/bibles/en_kjv.json',
  ),
];

class AppSettings extends ChangeNotifier {
  static const _key = 'settings.v1';

  PresentMode presentMode = PresentMode.auto;

  /// Whether the user picked a mode. Settings saved before `auto` existed hold
  /// "single" only because it was the default, so they are not taken as a choice.
  bool _modeChosen = false;

  List<BibleSource> imported = [];
  String bibleId = 'kjv';
  int bibleTheme = kStageTheme;
  int bibleSpan = 1;
  String lastRef = '';

  List<BibleSource> get bibles => [...kBundledBibles, ...imported];

  BibleSource get currentBible =>
      bibles.firstWhere((b) => b.id == bibleId, orElse: () => kBundledBibles.first);

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key);
      if (raw != null) {
        final j = jsonDecode(raw) as Map<String, dynamic>;
        _modeChosen = j['modeChosen'] == true;
        presentMode = _modeChosen
            ? (PresentMode.values.asNameMap()[j['mode']] ?? PresentMode.auto)
            : PresentMode.auto;
        imported = [
          for (final b in (j['imported'] as List? ?? const []))
            BibleSource.fromJson(b as Map<String, dynamic>),
        ];
        bibleId = j['bibleId'] as String? ?? 'kjv';
        bibleTheme = (j['bibleTheme'] as int? ?? kStageTheme).clamp(0, kThemes.length - 1).toInt();
        bibleSpan = (j['bibleSpan'] as int? ?? 1).clamp(1, 4).toInt();
        lastRef = j['lastRef'] as String? ?? '';
      }
    } catch (_) {}
    notifyListeners();
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _key,
        jsonEncode({
          'mode': presentMode.name,
          'modeChosen': _modeChosen,
          'imported': imported.map((b) => b.toJson()).toList(),
          'bibleId': bibleId,
          'bibleTheme': bibleTheme,
          'bibleSpan': bibleSpan,
          'lastRef': lastRef,
        }),
      );
    } catch (_) {}
  }

  void update({
    PresentMode? presentMode,
    String? bibleId,
    int? bibleTheme,
    int? bibleSpan,
    String? lastRef,
  }) {
    if (presentMode != null) _modeChosen = true;
    this.presentMode = presentMode ?? this.presentMode;
    this.bibleId = bibleId ?? this.bibleId;
    this.bibleTheme = bibleTheme ?? this.bibleTheme;
    this.bibleSpan = bibleSpan ?? this.bibleSpan;
    this.lastRef = lastRef ?? this.lastRef;
    notifyListeners();
    _save();
  }

  void addBible(BibleSource b) {
    imported = [...imported.where((x) => x.id != b.id), b];
    bibleId = b.id;
    notifyListeners();
    _save();
  }

  void removeBible(String id) {
    imported = imported.where((b) => b.id != id).toList();
    if (bibleId == id) bibleId = kBundledBibles.first.id;
    notifyListeners();
    _save();
  }
}
