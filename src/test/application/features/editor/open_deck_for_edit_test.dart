import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

final class MockDeckPicker extends Mock implements IDeckPicker;

void main() {
  group('OpenDeckForEditHandler', () {
    late MockDeckPicker mockDeckPicker;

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

      mockDeckPicker = MockDeckPicker();

      handler = OpenDeckForEditHandler(deckPicker: mockDeckPicker);

      request = OpenDeckForEditRequest(
        EditorSession(
          editing: const Deck(id: '0e1db163-ae67-4627-bcfa-eab60d011929'),
          reference: const Deck(id: '0e1db163-ae67-4627-bcfa-eab60d011929'),
        ),
      );
    });

    test(
      'should not open deck for edit if session have unsaved changes',
      () async {
        request = request.copyWith.session!(reference: null);

        await expectLater(
          handler.call(request),
          completion(isA<OpenDeckForEditUnsavedChanges>()),
        );
      },
    );

    test('should use deck if provided', () async {
      final deck = Deck(
        id: '458009fe-b247-40f0-82ec-bce3318b05bf',
        filePath: null,
        slides: [],
      );

      request = request.copyWith(deck: deck);

      await expectLater(
        handler.call(request),
        completion(
          isA<OpenDeckForEditSuccess>().having(
            (r) => r.session.editing,
            'editing',
            equals(deck),
          ),
        ),
      );

      verifyNever(() => mockDeckPicker.pickOne());
    });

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
            (r) => r.session.editing,
            'editing',
            equals(deck),
          ),
        ),
      );

      verify(() => mockDeckPicker.pickOne());
    });

    test('should create new session if no session is provided', () async {
      request = request.copyWith(session: null);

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
            (r) => r.session.editing,
            'editing',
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
  });
}
