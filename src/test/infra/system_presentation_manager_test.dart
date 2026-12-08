import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/infra/infra.dart';

void main() {
  group("SystemDeckPicker", () {
    late SystemPresentationManager presentationManager;

    setUp(() {
      presentationManager = SystemPresentationManager();
    });

    test("should start with no deck or slide being presented", () {
      expect(presentationManager.currentDeck, isNull);
      expect(presentationManager.currentSlide, isNull);
      expect(presentationManager.isPresenting, isFalse);
    });

    test("present should set deck", () async {
      final firstSlide = Slide();
      final deck = Deck(slides: [firstSlide]);

      await expectLater(presentationManager.present(deck), completes);

      expect(presentationManager.currentDeck, same(deck));
      expect(presentationManager.currentSlide, same(firstSlide));
    });
  });
}
