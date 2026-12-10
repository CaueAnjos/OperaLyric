import 'package:operalyric/domain/domain.dart';

abstract interface class IPresentationController {
  Future<void> present(Deck deck, {int slideIndex = 0});
  Future<void> black();

  Deck? get currentDeck;
  Slide? get currentSlide;

  bool get isPresenting;
}
