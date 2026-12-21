import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

void main() {
  group('SelectDeckForEditHandler', () {
    late SelectDeckForEditHandler handler;
    late SelectDeckForEditRequest request;

    const toEdit = Deck(
      id: '8502e403-5fbe-4b5d-8fa6-ca4e69e907c0',
      slides: [],
      filePath: null,
    );

    setUp(() {
      handler = SelectDeckForEditHandler();
      request = SelectDeckForEditRequest(null, toEdit: toEdit);
    });

    test('should select for edit', () async {
      await expectLater(
        handler.call(request),
        completion(
          isA<SelectDeckForEditSuccess>().having(
            (r) => r.session.editing,
            'editing',
            equals(toEdit),
          ),
        ),
      );
    });

    test('should not select for edit if session has unsaved changes', () async {
      request = request.copyWith(
        session: EditorSession(
          editing: const Deck(id: 'f43f5cac-26e2-48f1-943d-d71548bb4284'),
          reference: null,
        ),
      );

      await expectLater(
        handler.call(request),
        completion(isA<SelectDeckForEditUnsavedChanges>()),
      );
    });
  });
}
