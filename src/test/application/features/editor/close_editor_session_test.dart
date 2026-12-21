import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

void main() {
  group('CloseEditorSessionHandler', () {
    late CloseEditorSessionHandler handler;
    late CloseEditorSessionRequest request;

    setUp(() {
      handler = CloseEditorSessionHandler();
      request = CloseEditorSessionRequest(
        EditorSession(
          editing: const Deck(id: '1eae3348-c37b-42f5-ab61-8afab9318ad0'),
          reference: const Deck(id: '1eae3348-c37b-42f5-ab61-8afab9318ad0'),
        ),
      );
    });

    test('should close', () async {
      await expectLater(
        handler.call(request),
        completion(isA<CloseEditorSessionSuccess>()),
      );
    });

    test('should close if force', () async {
      request = request.copyWith(force: true);
      request = request.copyWith.session(reference: null);

      await expectLater(
        handler.call(request),
        completion(isA<CloseEditorSessionSuccess>()),
      );
    });

    test('should not close session if have unsaved changes', () async {
      request = request.copyWith.session(reference: null);

      await expectLater(
        handler.call(request),
        completion(isA<CloseEditorSessionUnsavedChanges>()),
      );
    });
  });
}
