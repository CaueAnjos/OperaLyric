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
        (_) => Future.value(Deck(slides: [])),
      );
      when(() => mockDeckLoader.error).thenReturn('This is a mock');

      handler = OpenDeckForEditHandler(
        editorController: mockEditorController,
        deckPicker: mockDeckPicker,
      );

      request = OpenDeckForEditRequest(loader: mockDeckLoader);
    });

    test(
        'should not set the current editing if editing and have unsaved changes',
        () async {
      when(() => mockEditorController.isEditing).thenReturn(true);
      when(() => mockEditorController.currentlyEditing)
          .thenReturn(Deck(dirty: true));

      await expectLater(
        handler.call(request),
        completion(isA<OpenDeckForEditResultUnsavedChanges>()),
      );
    });

    test('should pick if no deck is provided', () async {
      when(() => mockDeckPicker.pickOne()).thenAnswer(
        (_) => Future.value(Deck()),
      );

      await expectLater(
        handler.call(request),
        completion(isA<OpenDeckForEditResultSuccess>()),
      );

      verify(() => mockDeckPicker.pickOne());
    });

    test('should return a cancelled with no one is picked', () async {
      when(() => mockDeckPicker.pickOne()).thenAnswer(
        (_) => Future.value(null),
      );

      await expectLater(
        handler.call(request),
        completion(isA<OpenDeckForEditResultCancelled>()),
      );

      verify(() => mockDeckPicker.pickOne());
    });

    test('should return a could not load if the loader does not load the Deck ',
        () async {
      when(() => mockDeckPicker.pickOne()).thenAnswer(
        (_) => Future.value(Deck()),
      );
      when(() => mockDeckLoader.load(any())).thenAnswer(
        (_) => Future.value(Deck()),
      );

      await expectLater(
        handler.call(request),
        completion(isA<OpenDeckForEditResultCouldNotLoad>()),
      );
    });
  });
}
