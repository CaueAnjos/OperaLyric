import 'package:operalyric/domain/domain.dart';

abstract interface class IPresentationManager {
  Future<void> present(Deck deck);

  Future<Deck> get currentDeck;
  Future<Slide> get currentSlide;
}
