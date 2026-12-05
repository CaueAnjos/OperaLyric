import 'dart:async';
import 'dart:convert';

import 'package:OperaLyric/domain/entities/deck.dart';
import 'package:OperaLyric/domain/entities/slide.dart';
import 'package:OperaLyric/domain/entities/slide_layout.dart';
import 'package:OperaLyric/domain/entities/slide_theme.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DeckNotifier extends ChangeNotifier {
  static const _key = 'deck.v1';

  Deck? _deck;
  Deck? get deck => _deck;

  /// Is loaded if deck is filled
  bool get loaded => _deck != null;

  // For convenience
  List<Slide> get slides => _deck?.slides ?? const [];
  String? get filePath => _deck?.filePath;
  bool get dirty => _deck?.dirty ?? false;
  String get name => Deck.nameFromPath(filePath);

  Timer? _debounce;

  /// Used to load a Deck into the DeckNotifier and notify that the deck has changed
  Future<void> load() async {
    if (loaded) return;

    final prefs = await SharedPreferences.getInstance();

    if (prefs.get(_key) case String? raw) {
      // TODO: check if is really dirty
      _deck = raw == null
          ? Deck.starterDeck
          : _deck = Deck.fromJson(jsonDecode(raw));

      notifyListeners();
    }
  }

  List<Slide> _buildDefaultSlide({int? index, int? n}) {
    final at = index?.clamp(0, slides.length) ?? 0;
    final prev = at > 0 && at - 1 < slides.length ? slides[at - 1] : null;

    return List.generate(
        n ?? 1,
        (i) => Slide(
              title: 'New slide',
              layout: SlideLayout.bullets,
              theme: prev?.theme ?? SlideTheme.stage,
            ));
  }

  /// Inserts a new slide and notify listeners.
  /// Returns `null` if deck isn't loaded
  Slide? insert({int? index, Slide? slide}) {
    if (!loaded) return null;

    final at = index?.clamp(0, slides!.length) ?? 0;
    final s = slide ?? _buildDefaultSlide()[0];
    slides.insert(at, s);

    _changed();
    return s;
  }

  /// Inserts a new slides and notify listeners.
  void insertAll({int? index, List<Slide>? more, int n = 2}) {
    final at = index?.clamp(0, slides!.length) ?? 0;
    slides!.insertAll(at, more ?? _buildDefaultSlide(index: at, n: n));
    _changed();
  }

  /// Removes a slide and notify listeners.
  /// Returns `false` if deck isn't loaded or if the slide wasn't in the list
  bool remove(Slide slide) {
    if (!loaded) return false;

    if (slides.remove(slide)) {
      _changed();
      return true;
    }

    return false;
  }

  /// Moves slide at [from] to [to] and notify listeners.
  /// Returns early if deck isn't loaded or when [from] or [to] are out of bounds
  void move(int from, int to) {
    if (!loaded ||
        from < 0 ||
        from > slides.length ||
        to < 0 ||
        to > slides.length) {
      return;
    }

    final slide = slides.removeAt(from);
    slides.insert(to, slide);
    _changed();
  }

  /// Updates a slide and notify listeners.
  /// Returns `false` if deck isn't loaded or when deck doesn't contain [slide]
  bool update(Slide slide, Function(Slide) updateFunction) {
    if (!loaded || !slides.contains(slide)) return false;

    // Call the updateFunction that should update [slide]
    updateFunction(slide);

    _changed();
    return true;
  }

  /// Replaces the current deck with [deck] and notify listeners.
  void replaceDeck(Deck deck) {
    _deck = deck;
    notifyListeners();
    _persist();
  }

  void newDeck() => replaceDeck(
        Deck(
          slides: [
            Slide(title: 'Untitled slide', layout: SlideLayout.title),
          ],
        ),
      );

  void markSaved({String? path = ""}) {
    // Only if path == "" it uses _deck?.filePath
    _deck?.filePath = (path?.isEmpty ?? false) ? _deck?.filePath : path;
    _deck?.dirty = _deck?.filePath == null ? true : false;

    notifyListeners();
    _persist();
  }

  void _changed() {
    _deck?.dirty = true;
    notifyListeners();

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _save);
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key,
      jsonEncode(_deck?.toJson()),
    );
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
