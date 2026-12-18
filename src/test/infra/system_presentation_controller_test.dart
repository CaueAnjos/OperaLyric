import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/infra/infra.dart';

void main() {
  group('SystemDeckPicker', () {
    late SystemPresentationController presentationController;

    setUp(() {
      presentationController = SystemPresentationController();
    });

    test('should start with no deck or slide being presented', () {
      expect(presentationController.currentDeck, isNull);
      expect(presentationController.currentSlide, isNull);
      expect(presentationController.isPresenting, isFalse);
    });

    test('present should set deck', () async {
      const firstSlide = Slide(
        id: 'd815c7dc-ea6e-4080-8f3f-4ed7c96453d3',
        title: 'Hello',
        body: 'Body',
        layout: SlideLayout.title,
        theme: SlideTheme.midnight,
      );

      const deck = Deck(
        id: '2c4ea6e2-d7fc-45ce-b4da-62a3103cbef5',
        slides: [firstSlide],
        filePath: null,
      );

      await expectLater(presentationController.present(deck), completes);

      expect(presentationController.currentDeck, same(deck));
      expect(presentationController.currentSlide, same(firstSlide));
    });
  });
}
