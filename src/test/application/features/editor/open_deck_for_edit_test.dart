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
      registerFallbackValue(
        const Deck(
          id: '24a3be99-8303-4e4a-b91d-ba67b533a76d',
          filePath: null,
          slides: [],
        ),
      );

      mockEditorController = MockEditorController();
      when(() => mockEditorController.isEditing).thenReturn(false);

      mockDeckPicker = MockDeckPicker();

      mockDeckLoader = MockDeckLoader();
      when(() => mockDeckLoader.load(any())).thenAnswer(
        (invocation) => Future.value(
          DeckLoaderSuccess(
            loaded: (invocation.positionalArguments.first as Deck).copyWith(
              slides: [],
            ),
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
        final editing = const Deck(
          id: 'ca2d129f-d615-4390-bed9-822bcf90f1e2',
          filePath: null,
          slides: [],
        );
        when(() => mockEditorController.isEditing).thenReturn(true);
        when(() => mockEditorController.currentlyEditing).thenReturn(editing);
        when(() => mockEditorController.isDirty).thenReturn(true);

        await expectLater(
          handler.call(request),
          completion(
            isA<OpenDeckForEditUnsavedChanges>().having(
              (r) => r.editing,
              'editing Deck',
              equals(editing),
            ),
          ),
        );
      },
    );

    test('should pick if no deck is provided', () async {
      final deck = Deck(
        id: '458009fe-b247-40f0-82ec-bce3318b05bf',
        filePath: null,
        slides: [],
      );
      when(() => mockDeckPicker.pickOne())
          .thenAnswer((_) => Future.value(deck));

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
      when(() => mockDeckPicker.pickOne())
          .thenAnswer((_) => Future.value(null));

      await expectLater(
        handler.call(request),
        completion(isA<OpenDeckForEditCancelled>()),
      );

      verify(() => mockDeckPicker.pickOne());
    });

    test(
      'should return a could not load if the loader returns an error',
      () async {
        final deck = const Deck(
          id: 'ae88c987-55ad-4cd6-9592-e9b6c6489256',
          filePath: null,
          slides: [],
        );
        when(() => mockDeckPicker.pickOne())
            .thenAnswer((_) => Future.value(deck));
        when(() => mockDeckLoader.load(any())).thenAnswer(
          (_) => Future.value(
            DeckLoaderCouldNotLoad(message: 'this is a failure test'),
          ),
        );

        await expectLater(
          handler.call(request),
          completion(
            isA<OpenDeckForEditCouldNotLoad>()
                .having((r) => r.tryingToLoad, 'tryingToLoad', equals(deck))
                .having((r) => r.loader, 'loader', equals(mockDeckLoader))
                .having(
                  (r) => r.reason,
                  'reason',
                  isNot(isA<DeckLoaderSuccess>()),
                ),
          ),
        );
      },
    );
  });
}
