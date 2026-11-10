import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum SlideLayout { title, bullets, quote, lyrics, bible }

class DeckTheme {
  const DeckTheme(this.name, this.gradient, this.accent, {this.dark = true});
  final String name;
  final List<Color> gradient;
  final Color accent;
  final bool dark;
  Color get fg => dark ? Colors.white : const Color(0xFF1C1917);
}

const kThemes = <DeckTheme>[
  DeckTheme('Midnight', [Color(0xFF0F172A), Color(0xFF312E81)], Color(0xFF93C5FD)),
  DeckTheme('Coral', [Color(0xFF4C0519), Color(0xFFE11D48)], Color(0xFFFDE68A)),
  DeckTheme('Lagoon', [Color(0xFF042F2E), Color(0xFF0E7490)], Color(0xFF5EEAD4)),
  DeckTheme('Moss', [Color(0xFF14290F), Color(0xFF3F6212)], Color(0xFFD9F99D)),
  DeckTheme('Paper', [Color(0xFFFAFAF9), Color(0xFFE7E5E4)], Color(0xFFEA580C), dark: false),
  DeckTheme('Graphite', [Color(0xFF09090B), Color(0xFF3F3F46)], Color(0xFFF4F4F5)),
  // Pure black: best on projectors, for lyrics and Scripture.
  DeckTheme('Stage', [Color(0xFF000000), Color(0xFF050509)], Color(0xFFFBBF24)),
];

/// Index of the black theme used by default for songs and Bible passages.
const kStageTheme = 6;

int _idCounter = 0;
String newId() => '${DateTime.now().microsecondsSinceEpoch}-${_idCounter++}';

class Slide {
  const Slide({
    required this.id,
    this.title = '',
    this.body = '',
    this.label = '',
    this.layout = SlideLayout.title,
    this.theme = 0,
    this.ref,
    this.indexes = const [],
  });

  final String id;

  /// Title, quote attribution, song title or Bible reference, by layout.
  final String title;

  /// Main text. For lyrics: one lyric line per line. For Bible: one verse per
  /// line, each starting with its number.
  final String body;

  /// Lyrics: section name ("Chorus"). Bible: translation ("KJV").
  final String label;
  final SlideLayout layout;
  final int theme;

  /// Lyrics only: show the earlier section with this label instead of own text.
  final String? ref;

  /// Custom lookup keys (e.g. `Jo1:1`), searched like a dictionary.
  final List<String> indexes;

  Slide copyWith({
    String? id,
    String? title,
    String? body,
    String? label,
    SlideLayout? layout,
    int? theme,
    String? ref,
    bool clearRef = false,
    List<String>? indexes,
  }) =>
      Slide(
        id: id ?? this.id,
        title: title ?? this.title,
        body: body ?? this.body,
        label: label ?? this.label,
        layout: layout ?? this.layout,
        theme: theme ?? this.theme,
        ref: clearRef ? null : (ref ?? this.ref),
        indexes: indexes ?? this.indexes,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'body': body,
        'label': label,
        'layout': layout.name,
        'theme': theme,
        if (ref != null) 'ref': ref,
        if (indexes.isNotEmpty) 'indexes': indexes,
      };

  factory Slide.fromJson(Map<String, dynamic> j) => Slide(
        id: j['id'] as String? ?? newId(),
        title: j['title'] as String? ?? '',
        body: j['body'] as String? ?? '',
        label: j['label'] as String? ?? '',
        layout: SlideLayout.values.asNameMap()[j['layout']] ?? SlideLayout.title,
        theme: (j['theme'] as int? ?? 0).clamp(0, kThemes.length - 1).toInt(),
        ref: j['ref'] as String?,
        indexes: ((j['indexes'] as List?) ?? const []).whereType<String>().toList(),
      );
}

/// Replaces a "repeat section" slide with the content it points at.
Slide resolveSlide(List<Slide> all, Slide s) {
  final r = s.ref?.trim().toLowerCase();
  if (r == null) return s;
  for (final c in all) {
    if (c.id != s.id &&
        c.ref == null &&
        c.layout == SlideLayout.lyrics &&
        c.label.trim().toLowerCase() == r) {
      return c.copyWith(id: s.id, theme: s.theme, indexes: s.indexes);
    }
  }
  return s.copyWith(
    title: '',
    body: r.isEmpty ? '(Choose a section to repeat)' : '(Section \u201C${s.ref}\u201D not found)',
  );
}

List<Slide> resolveAll(List<Slide> all) => [for (final s in all) resolveSlide(all, s)];

class Deck extends ChangeNotifier {
  static const _key = 'deck.v1';

  List<Slide> slides = [];
  bool loaded = false;

  /// Markdown file this deck was opened from / last saved to, if any.
  String? filePath;

  /// True when the deck has edits that are not in [filePath] yet.
  bool dirty = false;

  Timer? _debounce;

  String get name => filePath == null ? 'Untitled' : stripExtension(baseName(filePath!));

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key);
      if (raw != null) {
        final data = jsonDecode(raw);
        final list = data is List ? data : (data as Map)['slides'] as List;
        slides = list.map((e) => Slide.fromJson(e as Map<String, dynamic>)).toList();
        if (data is Map) {
          filePath = data['path'] as String?;
          dirty = data['dirty'] as bool? ?? false;
        }
      }
    } catch (_) {
      // Fall through to the starter deck.
    }
    if (slides.isEmpty) slides = _starter();
    loaded = true;
    notifyListeners();
  }

  List<Slide> _starter() => [
        Slide(
          id: newId(),
          title: 'Your first deck',
          body: 'Write slides on the left, present them full screen',
          layout: SlideLayout.title,
          theme: 0,
        ),
        Slide(
          id: newId(),
          title: 'Three layouts',
          body: 'Title slides for openers\nBullet slides, one line per point\nQuote slides for a single big idea',
          layout: SlideLayout.bullets,
          theme: 2,
        ),
        Slide(
          id: newId(),
          title: 'While presenting',
          body: 'Arrow keys, space or a tap to move\nEsc closes the presentation\nControls fade out after a moment',
          layout: SlideLayout.bullets,
          theme: 5,
        ),
        Slide(
          id: newId(),
          title: 'Anyone who ships it',
          body: 'Make it simple enough that the next change is obvious.',
          layout: SlideLayout.quote,
          theme: 1,
        ),
      ];

  Slide? byId(String id) {
    for (final s in slides) {
      if (s.id == id) return s;
    }
    return null;
  }

  int indexOf(String id) => slides.indexWhere((s) => s.id == id);

  Slide add({int? after}) {
    final at = (after ?? slides.length - 1) + 1;
    final prev = at > 0 && at - 1 < slides.length ? slides[at - 1] : null;
    final s = Slide(
      id: newId(),
      title: 'New slide',
      layout: SlideLayout.bullets,
      theme: prev?.theme ?? 0,
    );
    slides.insert(at.clamp(0, slides.length).toInt(), s);
    _changed();
    return s;
  }

  Slide? duplicate(String id) {
    final i = indexOf(id);
    if (i < 0) return null;
    final copy = slides[i].copyWith(id: newId());
    slides.insert(i + 1, copy);
    _changed();
    return copy;
  }

  void remove(String id) {
    slides.removeWhere((s) => s.id == id);
    _changed();
  }

  void move(int from, int to) {
    final s = slides.removeAt(from);
    slides.insert(to, s);
    _changed();
  }

  void update(
    String id, {
    String? title,
    String? body,
    String? label,
    SlideLayout? layout,
    int? theme,
    String? ref,
    bool clearRef = false,
    List<String>? indexes,
  }) {
    final i = indexOf(id);
    if (i < 0) return;
    slides[i] = slides[i].copyWith(
      title: title,
      body: body,
      label: label,
      layout: layout,
      theme: theme,
      ref: ref,
      clearRef: clearRef,
      indexes: indexes,
    );
    _changed();
  }

  /// Inserts [more] after index [after] (or at the end).
  void addAll(List<Slide> more, {int? after}) {
    final at = ((after ?? slides.length - 1) + 1).clamp(0, slides.length).toInt();
    slides.insertAll(at, more);
    _changed();
  }

  Slide resolve(Slide s) => resolveSlide(slides, s);
  List<Slide> get resolvedSlides => resolveAll(slides);

  /// Section names that a lyrics slide can repeat.
  List<String> sectionLabels({String? except}) {
    final seen = <String>{};
    final out = <String>[];
    for (final s in slides) {
      if (s.id == except || s.ref != null || s.layout != SlideLayout.lyrics) continue;
      final l = s.label.trim();
      if (l.isNotEmpty && seen.add(l.toLowerCase())) out.add(l);
    }
    return out;
  }

  /// Replaces the whole deck, e.g. after opening a file. Not dirty afterwards.
  void replaceAll(List<Slide> next, {String? path}) {
    slides = next;
    filePath = path;
    dirty = false;
    notifyListeners();
    _persist();
  }

  void newDeck() => replaceAll([
        Slide(id: newId(), title: 'Untitled slide', layout: SlideLayout.title),
      ]);

  void markSaved(String path) {
    filePath = path;
    dirty = false;
    notifyListeners();
    _persist();
  }

  void _changed() {
    dirty = true;
    notifyListeners();
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _save);
  }

  // Working copy kept in app storage so nothing is lost between launches.
  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _key,
        jsonEncode({
          'slides': slides.map((s) => s.toJson()).toList(),
          'path': filePath,
          'dirty': dirty,
        }),
      );
    } catch (_) {}
  }

  void _persist() {
    _debounce?.cancel();
    _save();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}



// ─────────────────────────────────────────────────────────────────────────
// Path helpers (no dependency on package:path)
// ─────────────────────────────────────────────────────────────────────────

String baseName(String path) => path.split(RegExp(r'[\\/]')).last;

String stripExtension(String file) {
  final i = file.lastIndexOf('.');
  return i > 0 ? file.substring(0, i) : file;
}
