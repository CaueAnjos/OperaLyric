import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

final class MockEditorController extends Mock implements IEditorController;

final class MockDeckPicker extends Mock implements IDeckPicker;

final class MockNotifier extends Mock implements INotifier;

void main() {
  group('OpenDeckForEditHandler', () {
    late MockEditorController mockEditorController;
    late MockDeckPicker mockDeckPicker;
    late MockNotifier mockNotifier;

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

      registerFallbackValue(NotificationLevel.info);

      mockNotifier = MockNotifier();
      when(() => mockNotifier.snack(any(), any()))
          .thenAnswer((_) => Future.value());

      mockEditorController = MockEditorController();
      when(() => mockEditorController.haveUnsavedChanges).thenReturn(false);

      mockDeckPicker = MockDeckPicker();

      handler = OpenDeckForEditHandler(
        editorController: mockEditorController,
        deckPicker: mockDeckPicker,
        notifier: mockNotifier,
      );

      request = OpenDeckForEditRequest();
    });

    test(
      'should not set the current editing if editing and have unsaved changes',
      () async {
        final editing = const Deck(
          id: 'ca2d129f-d615-4390-bed9-822bcf90f1e2',
          filePath: null,
          slides: [],
        );
        when(() => mockEditorController.currentlyEditing).thenReturn(editing);
        when(() => mockEditorController.haveUnsavedChanges).thenReturn(true);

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
        completion(isA<OpenDeckForEditSuccess>()),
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
  });
}
