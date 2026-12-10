import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/infra/infra.dart';

void main() {
  group("SystemDeckPicker", () {
    late SystemPresentationController presentationController;

    setUp(() {
      presentationController = SystemPresentationController();
    });

    test("should start with no deck or slide being presented", () {
      expect(presentationController.currentDeck, isNull);
      expect(presentationController.currentSlide, isNull);
      expect(presentationController.isPresenting, isFalse);
    });

    test("present should set deck", () async {
      final firstSlide = Slide();
      final deck = Deck(slides: [firstSlide]);

      await expectLater(presentationController.present(deck), completes);

      expect(presentationController.currentDeck, same(deck));
      expect(presentationController.currentSlide, same(firstSlide));
    });
  });
}
