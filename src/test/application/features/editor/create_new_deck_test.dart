import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

void main() {
  group('CreateNewDeckHandler', () {
    late CreateNewDeckHandler handler;
    late CreateNewDeckRequest request;

    setUp(() {
      handler = CreateNewDeckHandler();
      request = CreateNewDeckRequest(
        EditorSession(
          editing: const Deck(id: '50e93300-fefd-4881-ad3a-e53d7a24fdfa'),
        ),
      );
    });

    test('should create new deck', () async {
      await expectLater(
        handler.call(request),
        completion(isA<CreateNewDeckSuccess>()),
      );
    });

    test(
      'should not create new deck if session have unsaved changes',
      () async {
        request = request.copyWith.session(isDirty: true);

        await expectLater(
          handler.call(request),
          completion(isA<CreateNewDeckUnsavedChanges>()),
        );
      },
    );
  });
}
