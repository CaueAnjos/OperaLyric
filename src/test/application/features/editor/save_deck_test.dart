import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

final class MockDeckRepository extends Mock implements IDeckRepository;

final class MockDeckPicker extends Mock implements IDeckPicker;

void main() {
  group('SelectDeckForEditHandler', () {
    late MockDeckPicker mockDeckPicker;
    late MockDeckRepository mockDeckRepository;
    late SaveDeckHandler handler;
    late SaveDeckRequest request;

    setUp(() {
      registerFallbackValue(
        const Deck(
          id: '8502e403-5fbe-4b5d-8fa6-ca4e69e907c0',
          filePath: '/home/user/my_deck.md',
        ),
      );

      mockDeckPicker = MockDeckPicker();
      when(() => mockDeckPicker.pickSaveLocation(any()))
          .thenAnswer((_) => Future.value(Uri.file('/home/user/my_deck.md')));

      mockDeckRepository = MockDeckRepository();
      when(() => mockDeckRepository.save(any()))
          .thenAnswer((_) => Future.value(Uri.file('/home/user/my_deck.md')));

      handler = SaveDeckHandler(
        deckPicker: mockDeckPicker,
        deckRepository: mockDeckRepository,
      );

      request = SaveDeckRequest(
        EditorSession(
          editing: const Deck(id: '8fde9925-8e2f-46e4-97aa-f4e885b3534b'),
        ),
      );
    });

    test('should save normaly', () async {
      await expectLater(
        handler.call(request),
        completion(
          isA<SaveDeckSuccess>().having(
            (r) => r.session.isDirty,
            'isDirty',
            isFalse,
          ),
        ),
      );

      verify(() => mockDeckRepository.save(any()));
    });

    test('should ask to pick save location if no file path', () async {
      request = request.copyWith.session.editing(filePath: null);

      await expectLater(
        handler.call(request),
        completion(
          isA<SaveDeckSuccess>().having(
            (r) => r.session.isDirty,
            'isDirty',
            isFalse,
          ),
        ),
      );

      verify(() => mockDeckPicker.pickSaveLocation(any()));
      verify(() => mockDeckRepository.save(any()));
    });

    test('should ask to pick save location if file path is empty', () async {
      request = request.copyWith.session.editing(filePath: '');

      await expectLater(
        handler.call(request),
        completion(
          isA<SaveDeckSuccess>().having(
            (r) => r.session.isDirty,
            'isDirty',
            isFalse,
          ),
        ),
      );

      verify(() => mockDeckPicker.pickSaveLocation(any()));
      verify(() => mockDeckRepository.save(any()));
    });

    test('should ask to pick save location if shouldSelect', () async {
      request = request.copyWith(shouldSelect: true);

      await expectLater(
        handler.call(request),
        completion(
          isA<SaveDeckSuccess>().having(
            (r) => r.session.isDirty,
            'isDirty',
            isFalse,
          ),
        ),
      );

      verify(() => mockDeckPicker.pickSaveLocation(any()));
      verify(() => mockDeckRepository.save(any()));
    });

    test('should cancel if not file path and no pick save location', () async {
      request = request.copyWith.session.editing(filePath: null);
      when(() => mockDeckPicker.pickSaveLocation(any()))
          .thenAnswer((_) => Future.value(null));

      await expectLater(
        handler.call(request),
        completion(isA<SaveDeckCancelled>()),
      );

      verifyNever(() => mockDeckRepository.save(any()));
    });
  });
}
