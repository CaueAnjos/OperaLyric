import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

final class MockEditorController extends Mock implements IEditorController;

void main() {
  group('CloseEditorSessionHandler', () {
    late MockEditorController mockEditorController;
    late CloseEditorSessionHandler handler;
    late CloseEditorSessionRequest request;

    setUp(() {
      mockEditorController = MockEditorController();

      handler = CloseEditorSessionHandler(
        editorController: mockEditorController,
      );
      request = CloseEditorSessionRequest();
    });

    test('should close if do not have unsaved changes', () async {
      when(() => mockEditorController.haveUnsavedChanges).thenReturn(false);

      await expectLater(
        handler.call(request),
        completion(isA<CloseEditorSessionSuccess>()),
      );

      verify(() => mockEditorController.currentlyEditing = null);
    });

    test('should not close session if have unsaved changes', () async {
      final editing = const Deck(id: 'f6ea5803-5e93-45b2-b700-8665ffde736d');

      when(() => mockEditorController.currentlyEditing).thenReturn(editing);
      when(() => mockEditorController.haveUnsavedChanges).thenReturn(true);

      await expectLater(
        handler.call(request),
        completion(
          isA<CloseEditorSessionUnsavedChanges>().having(
            (r) => r.editing,
            'editing Deck',
            same(editing),
          ),
        ),
      );

      verifyNever(() => mockEditorController.currentlyEditing = any());
    });
  });
}
