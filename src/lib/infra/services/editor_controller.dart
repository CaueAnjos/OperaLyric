import 'dart:async';

import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/entities/deck.dart';
import 'package:operalyric/domain/entities/slide.dart';

final class EditorController implements IEditorController {
  Deck? _currentlyEditing;
  Slide? _selected;

  @override
  Deck? get currentlyEditing => _currentlyEditing;

  @override
  set currentlyEditing(Deck? deck) {
    _currentlyEditing = deck;
    selected = deck?.slides.firstOrNull;

    _isDirty = false;
    _push();
  }

  @override
  Slide? get selected => _selected;

  @override
  set selected(Slide? slide) {
    final deck = currentlyEditing;
    if (deck == null) return;

    _selected = slide;
    _push();
  }

  @override
  bool get haveUnsavedChanges => isDirty && isEditing;

  @override
  bool get isDirty => _isDirty;
  bool _isDirty = false;

  @override
  bool get isEditing => currentlyEditing != null;

  @override
  Future<void> addSlide(Slide slide, {int at = 0}) async {
    final deck = currentlyEditing;
    if (deck == null) return;

    _currentlyEditing = deck.copyWith(
      slides: [...deck.slides]..insert(at, slide),
    );
    _isDirty = true;
    _push();
  }

  @override
  Future<void> removeSlide(Slide slide) async {
    final deck = currentlyEditing;
    if (deck == null) return;

    _currentlyEditing = deck.copyWith(
      slides: [...deck.slides.where((s) => s.id != slide.id)],
    );

    if (slide.id == selected?.id) {
      _selected = null;
    }

    _isDirty = true;
    _push();
  }

  @override
  Future<void> updateSlide(Slide slide) async {
    final deck = currentlyEditing;
    if (deck == null) return;

    _currentlyEditing = deck.copyWith(
      slides: [...deck.slides.map((s) => s.id == slide.id ? slide : s)],
    );

    if (slide.id == selected?.id) {
      _selected = slide;
    }

    _isDirty = true;
    _push();
  }

  @override
  Future<void> moveSlide({required int from, required int to}) async {
    final deck = currentlyEditing;
    if (deck == null) return;

    final slide = deck.slides[from];

    _currentlyEditing = deck.copyWith(
      slides: [...deck.slides.where((s) => s.id != slide.id)]
        ..insert(to, slide),
    );

    _isDirty = true;
    _push();
  }

  final _controller = StreamController<Deck?>.broadcast();

  void _push() => _controller.add(currentlyEditing);

  @override
  Stream<Deck?> watch() async* {
    yield* _controller.stream;
  }

  @override
  void notifySaved(String? path) {
    final deck = _currentlyEditing;
    if (deck == null) return;

    if (path != null) _currentlyEditing = deck.copyWith(filePath: path);

    _isDirty = false;
    _push();
  }
}
