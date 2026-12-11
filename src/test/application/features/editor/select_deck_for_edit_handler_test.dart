import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

final class MockEditorController extends Mock implements IEditorController {}

void main() {
  group("SelectDeckForEditHandler", () {
    late MockEditorController mockEditorController;
    late SelectDeckForEditHandler handler;
    late SelectDeckForEditRequest request;

    setUp(() {
      mockEditorController = MockEditorController();

      handler =
          SelectDeckForEditHandler(editorController: mockEditorController);
      request = SelectDeckForEditRequest(toEdit: Deck());
    });

    test("should set the current editing if not editing", () async {
      when(() => mockEditorController.isEditing).thenReturn(false);

      await expectLater(
        handler.call(request),
        completion(isA<SelectDeckForEditResultSuccess>()),
      );

      verify(() => mockEditorController.currentlyEditing = any());
    });

    test(
        "should not set the current editing if editing and have unsaved changes",
        () async {
      when(() => mockEditorController.isEditing).thenReturn(true);
      when(() => mockEditorController.currentlyEditing)
          .thenReturn(Deck(dirty: true));

      await expectLater(
        handler.call(request),
        completion(isA<SelectDeckForEditResultUnsavedChanges>()),
      );

      verifyNever(() => mockEditorController.currentlyEditing = any());
    });
  });
}
