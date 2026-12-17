import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/infra/services/editor_controller.dart';

void main() {
  group('EditorController filled', () {
    late EditorController editorController;

    setUp(() {
      editorController = EditorController();

      editorController.currentlyEditing = Deck.starterDeck;
    });

    test('should start with no editing', () {
      expect(editorController.currentlyEditing, isNotNull);
      expect(editorController.haveUnsavedChanges, isFalse);
      expect(editorController.isDirty, isFalse);
      expect(editorController.isEditing, isTrue);
    });

    test('addSlide should add a slide', () async {
      const slide = Slide(
        id: 'f9233862-acd6-4651-9780-899d4ad36f2a',
        title: 'New slide',
        body: 'body',
        layout: SlideLayout.title,
        theme: SlideTheme.midnight,
      );
      editorController.addSlide(slide);

      expect(editorController.currentlyEditing?.slides, isNotEmpty);
      expect(editorController.currentlyEditing?.slides, contains(slide));
      expect(editorController.isDirty, isTrue);
    });

    test('removeSlide should remove a slide', () async {
      final slide = editorController.currentlyEditing!.slides[0];
      editorController.removeSlide(slide);

      expect(editorController.currentlyEditing?.slides, isNotEmpty);
      expect(editorController.currentlyEditing?.slides, isNot(contains(slide)));
      expect(editorController.isDirty, isTrue);
    });

    test('updateSlide should updade a slide', () async {
      final slide = editorController.currentlyEditing!.slides[0].copyWith(
        title: 'New title ',
      );
      editorController.updateSlide(slide);

      expect(editorController.currentlyEditing?.slides, isNotEmpty);
      expect(editorController.currentlyEditing?.slides, contains(slide));
      expect(editorController.isDirty, isTrue);
    });

    test('moveSlide should move a slide', () async {
      final slide = editorController.currentlyEditing!.slides[0];
      editorController.moveSlide(from: 0, to: 2);

      expect(editorController.currentlyEditing?.slides, isNotEmpty);
      expect(editorController.currentlyEditing?.slides, contains(slide));
      expect(editorController.currentlyEditing?.slides[2], equals(slide));
      expect(
        editorController.currentlyEditing?.slides[0],
        isNot(equals(slide)),
      );
      expect(editorController.isDirty, isTrue);
    });
  });
}
