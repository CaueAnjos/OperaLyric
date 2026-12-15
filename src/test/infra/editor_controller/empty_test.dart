import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/infra/services/editor_controller.dart';

void main() {
  group('EditorController empty', () {
    late EditorController editorController;

    setUp(() {
      editorController = EditorController();
    });

    test('should start with no editing', () {
      expect(editorController.currentlyEditing, isNull);
      expect(editorController.haveUnsavedChanges, isFalse);
      expect(editorController.isDirty, isFalse);
      expect(editorController.isEditing, isFalse);
    });

    test('addSlide should not add a slide', () async {
      const slide = Slide(
        id: 'f9233862-acd6-4651-9780-899d4ad36f2a',
        title: 'New slide',
        body: 'body',
        layout: SlideLayout.title,
        theme: SlideTheme.midnight,
      );
      editorController.addSlide(slide);

      expect(editorController.currentlyEditing?.slides, isNull);
    });
  });
}
