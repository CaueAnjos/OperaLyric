import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

final class SystemPresentationController implements IPresentationController {
  Deck? _currentDeck;
  Slide? _currentSlide;

  @override
  Deck? get currentDeck => _currentDeck;

  @override
  Slide? get currentSlide => _currentSlide;

  @override
  bool get isPresenting => currentDeck != null;

  @override
  Future<void> present(Deck deck, {int slideIndex = 0}) async {
    if (!deck.loaded) return;

    final i =
        slideIndex < deck.slides!.length && slideIndex >= 0 ? slideIndex : 0;

    _currentDeck = deck;
    _currentSlide = deck.slides?[i];

    // TODO: implement present
  }

  @override
  Future<void> black() {
    // TODO: implement black
    throw UnimplementedError();
  }
}
