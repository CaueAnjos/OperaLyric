import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

final class MockEditorController extends Mock implements IEditorController {}

final class MockDeckPicker extends Mock implements IDeckPicker {}

final class MockDeckLoader extends Mock implements IDeckLoader {}

void main() {
  group('OpenDeckForEditHandler', () {
    late MockEditorController mockEditorController;
    late MockDeckPicker mockDeckPicker;
    late MockDeckLoader mockDeckLoader;

    late OpenDeckForEditHandler handler;
    late OpenDeckForEditRequest request;

    setUp(() {
      registerFallbackValue(Deck());

      mockEditorController = MockEditorController();
      when(() => mockEditorController.isEditing).thenReturn(false);

      mockDeckPicker = MockDeckPicker();

      mockDeckLoader = MockDeckLoader();
      when(() => mockDeckLoader.load(any())).thenAnswer(
        (invocation) => Future.value(
          DeckLoaderSuccess(
            loaded: (invocation.positionalArguments.first as Deck)
                .copyWith(slides: []),
          ),
        ),
      );

      handler = OpenDeckForEditHandler(
        editorController: mockEditorController,
        deckPicker: mockDeckPicker,
      );

      request = OpenDeckForEditRequest(loader: mockDeckLoader);
    });

    test(
        'should not set the current editing if editing and have unsaved changes',
        () async {
      final editing = Deck(dirty: true);
      when(() => mockEditorController.isEditing).thenReturn(true);
      when(() => mockEditorController.currentlyEditing).thenReturn(editing);

      await expectLater(
        handler.call(request),
        completion(isA<OpenDeckForEditUnsavedChanges>().having(
          (r) => r.editing,
          'editing Deck',
          equals(editing),
        )),
      );
    });

    test('should pick if no deck is provided', () async {
      final deck = Deck();
      when(() => mockDeckPicker.pickOne()).thenAnswer(
        (_) => Future.value(deck),
      );

      await expectLater(
        handler.call(request),
        completion(
          isA<OpenDeckForEditSuccess>().having(
            (r) => r.deck,
            'deck',
            equals(deck),
          ),
        ),
      );

      verify(() => mockDeckPicker.pickOne());
    });

    test('should return a cancelled with no one is picked', () async {
      when(() => mockDeckPicker.pickOne()).thenAnswer(
        (_) => Future.value(null),
      );

      await expectLater(
        handler.call(request),
        completion(isA<OpenDeckForEditCancelled>()),
      );

      verify(() => mockDeckPicker.pickOne());
    });

    test('should return a could not load if the loader returns an error',
        () async {
      final deck = Deck();
      when(() => mockDeckPicker.pickOne()).thenAnswer(
        (_) => Future.value(deck),
      );
      when(() => mockDeckLoader.load(any())).thenAnswer(
        (_) => Future.value(
          DeckLoaderCouldNotLoad(message: 'this is a failure test'),
        ),
      );

      await expectLater(
        handler.call(request),
        completion(
          isA<OpenDeckForEditCouldNotLoad>()
              .having(
                (r) => r.tryingToLoad,
                'tryingToLoad',
                equals(deck),
              )
              .having(
                (r) => r.loader,
                'loader',
                equals(mockDeckLoader),
              )
              .having(
                (r) => r.reason,
                'reason',
                isNot(isA<DeckLoaderSuccess>()),
              ),
        ),
      );
    });
  });
}
