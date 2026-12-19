import 'package:flutter_test/flutter_test.dart';
import 'package:logger/logger.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

final class MockEditorController extends Mock implements IEditorController;

final class MockDeckRepository extends Mock implements IDeckRepository;

final class MockDeckPicker extends Mock implements IDeckPicker;

final class MockLogger extends Mock implements Logger;

final class MockNotifier extends Mock implements INotifier;

void main() {
  group('SelectDeckForEditHandler', () {
    late MockEditorController mockEditorController;
    late MockDeckPicker mockDeckPicker;
    late MockDeckRepository mockDeckRepository;
    late MockNotifier mockNotifier;
    late SaveDeckHandler handler;
    late SaveDeckRequest request;

    setUp(() {
      registerFallbackValue(
        const Deck(
          id: '8502e403-5fbe-4b5d-8fa6-ca4e69e907c0',
          filePath: '/home/user/my_deck.md',
        ),
      );

      registerFallbackValue(NotificationLevel.info);

      mockNotifier = MockNotifier();
      when(() => mockNotifier.snack(any(), any()))
          .thenAnswer((_) => Future.value());

      mockEditorController = MockEditorController();
      mockDeckPicker = MockDeckPicker();
      when(() => mockDeckPicker.pickSaveLocation(any()))
          .thenAnswer((_) => Future.value(Uri.file('/home/user/my_deck.md')));

      mockDeckRepository = MockDeckRepository();
      when(() => mockDeckRepository.save(any()))
          .thenAnswer((_) => Future.value(Uri.file('/home/user/my_deck.md')));

      handler = SaveDeckHandler(
        editorController: mockEditorController,
        deckPicker: mockDeckPicker,
        deckRepository: mockDeckRepository,
        logger: MockLogger(),
        notifier: mockNotifier,
      );

      request = SaveDeckRequest(
        toSave: const Deck(
          id: '8502e403-5fbe-4b5d-8fa6-ca4e69e907c0',
          slides: [],
          filePath: '/home/user/my_deck.md',
        ),
      );
    });

    test('should save normaly', () async {
      await expectLater(
        handler.call(request),
        completion(isA<SaveDeckSuccess>()),
      );

      verify(() => mockDeckRepository.save(any()));
    });

    test('should ask to pick save location if no file path', () async {
      request = SaveDeckRequest(
        toSave: const Deck(
          id: '86c9e791-cc5d-48a9-8aea-770579045e8f',
          filePath: null,
        ),
      );

      await expectLater(
        handler.call(request),
        completion(isA<SaveDeckSuccess>()),
      );

      verify(() => mockDeckPicker.pickSaveLocation(any()));
      verify(() => mockDeckRepository.save(any()));
    });

    test('should ask to pick save location if shouldSelect', () async {
      request = SaveDeckRequest(
        toSave: const Deck(
          id: '86c9e791-cc5d-48a9-8aea-770579045e8f',
          filePath: '/home/user/already.md',
        ),

        shouldSelect: true,
      );

      await expectLater(
        handler.call(request),
        completion(isA<SaveDeckSuccess>()),
      );

      verify(() => mockDeckPicker.pickSaveLocation(any()));
      verify(() => mockDeckRepository.save(any()));
    });

    test('should cancel if not file path and no pick save location', () async {
      request = SaveDeckRequest(
        toSave: const Deck(
          id: '86c9e791-cc5d-48a9-8aea-770579045e8f',
          filePath: null,
        ),
      );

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
