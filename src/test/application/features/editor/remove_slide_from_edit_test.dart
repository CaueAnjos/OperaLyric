import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

final class MockEditorController extends Mock implements IEditorController;

final class MockPresentationController extends Mock
    implements IPresentationController;

void main() {
  group('SelectDeckForEditHandler', () {
    late MockEditorController mockEditorController;
    late MockPresentationController mockPresentationController;
    late RemoveSlideFromEditHandler handler;
    late RemoveSlideFromEditRequest request;
    late Slide toRemove;

    setUp(() {
      registerFallbackValue(
        const Slide(id: 'a9efa3df-7de5-4fb7-a3b9-de7e1ed93837'),
      );

      toRemove = const Slide(id: '91c1a6fc-894a-4f9c-b785-379979c52d83');

      mockEditorController = MockEditorController();
      when(() => mockEditorController.selected).thenReturn(toRemove);
      when(() => mockEditorController.removeSlide(any()))
          .thenAnswer((_) => Future.value());

      mockPresentationController = MockPresentationController();
      when(() => mockPresentationController.currentSlide)
          .thenReturn(const Slide(id: 'bb31050c-ff8d-406f-9f74-077f5bfca8eb'));

      handler = RemoveSlideFromEditHandler(
        editorController: mockEditorController,
        presentationController: mockPresentationController,
      );

      request = RemoveSlideFromEditRequest(toRemove: toRemove);
    });

    test('shoud not change seleced if toRemove == presented', () async {
      when(() => mockPresentationController.currentSlide).thenReturn(toRemove);

      await expectLater(
        handler.call(request),
        completion(isA<RemoveSlideFromEditBeingPresented>()),
      );

      verifyNever(() => mockEditorController.selected = any());
    });

    test('shoud not change seleced if toRemove != selected', () async {
      when(() => mockEditorController.selected)
          .thenReturn(const Slide(id: '4af6aa90-1a06-4ad9-a7a9-3bee9ca2f81d'));

      await expectLater(
        handler.call(request),
        completion(isA<RemoveSlideFromEditSuccess>()),
      );

      verifyNever(() => mockEditorController.selected = any());
    });

    test('shoud change seleced if toRemove == selected on end', () async {
      when(() => mockEditorController.currentlyEditing).thenReturn(
        Deck(
          id: 'b8804dad-3b89-48c3-8d45-8a2b2e1e9656',
          slides: List.generate(10, (i) => Slide(id: '$i'))
            ..insert(10, toRemove),
        ),
      );

      await expectLater(
        handler.call(request),
        completion(isA<RemoveSlideFromEditSuccess>()),
      );

      verify(() => mockEditorController.selected = any(that: isNotNull));
    });

    test('shoud change seleced if toRemove == selected on midle', () async {
      when(() => mockEditorController.currentlyEditing).thenReturn(
        Deck(
          id: 'b8804dad-3b89-48c3-8d45-8a2b2e1e9656',
          slides: List.generate(10, (i) => Slide(id: '$i'))
            ..insert(5, toRemove),
        ),
      );

      await expectLater(
        handler.call(request),
        completion(isA<RemoveSlideFromEditSuccess>()),
      );

      verify(() => mockEditorController.selected = any(that: isNotNull));
    });

    test('shoud change seleced if toRemove == selected on midle', () async {
      when(() => mockEditorController.currentlyEditing).thenReturn(
        Deck(
          id: 'b8804dad-3b89-48c3-8d45-8a2b2e1e9656',
          slides: List.generate(10, (i) => Slide(id: '$i'))
            ..insert(0, toRemove),
        ),
      );

      await expectLater(
        handler.call(request),
        completion(isA<RemoveSlideFromEditSuccess>()),
      );

      verify(() => mockEditorController.selected = any(that: isNotNull));
    });
  });
}
