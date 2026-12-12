import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

final class MockEditorController extends Mock implements IEditorController {}

void main() {
  group('SelectDeckForEditHandler', () {
    late MockEditorController mockEditorController;
    late SelectDeckForEditHandler handler;
    late SelectDeckForEditRequest request;

    setUp(() {
      mockEditorController = MockEditorController();

      handler = SelectDeckForEditHandler(
        editorController: mockEditorController,
      );
      request = SelectDeckForEditRequest(
        toEdit: const Deck(
          id: '8502e403-5fbe-4b5d-8fa6-ca4e69e907c0',
          slides: [],
          filePath: null,
        ),
      );
    });

    test('should set the current editing if not editing', () async {
      when(() => mockEditorController.isEditing).thenReturn(false);

      await expectLater(
        handler.call(request),
        completion(isA<SelectDeckForEditSuccess>()),
      );

      verify(() => mockEditorController.currentlyEditing = any());
    });

    test(
      'should not set the current editing if editing and have unsaved changes',
      () async {
        final editing = const Deck(
          id: 'f6ea5803-5e93-45b2-b700-8665ffde736d',
          slides: [],
          filePath: null,
        );

        when(() => mockEditorController.isEditing).thenReturn(true);
        when(() => mockEditorController.currentlyEditing).thenReturn(editing);
        when(() => mockEditorController.isDirty).thenReturn(true);

        await expectLater(
          handler.call(request),
          completion(
            isA<SelectDeckForEditUnsavedChanges>().having(
              (r) => r.editing,
              'editing Deck',
              same(editing),
            ),
          ),
        );

        verifyNever(() => mockEditorController.currentlyEditing = any());
      },
    );
  });
}
