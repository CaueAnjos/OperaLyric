import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

void main() {
  group('CreateNewDeckHandler', () {
    late CreateNewDeckHandler handler;
    late CreateNewDeckRequest request;

    setUp(() {
      handler = CreateNewDeckHandler();
      request = CreateNewDeckRequest();
    });

    test('should create new deck', () async {
      await expectLater(
        handler.call(request),
        completion(
          isA<CreateNewDeckSuccess>()
              .having((r) => r.session.isDirty, 'isDirty', isTrue)
              .having((r) => r.session.editing.filePath, 'filePath', isNull)
              .having((r) => r.session.reference, 'reference', isNull),
        ),
      );
    });

    test(
      'should not create new deck if session have unsaved changes',
      () async {
        request = request.copyWith(
          session: EditorSession(
            editing: const Deck(id: '50e93300-fefd-4881-ad3a-e53d7a24fdfa'),
            reference: null,
          ),
        );

        await expectLater(
          handler.call(request),
          completion(isA<CreateNewDeckUnsavedChanges>()),
        );
      },
    );
  });
}
