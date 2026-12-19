import 'package:operalyric/domain/domain.dart';

abstract interface class IEditorController {
  Deck? currentlyEditing;
  Slide? selected;

  bool get haveUnsavedChanges;
  bool get isDirty;
  bool get isEditing;

  void notifySaved(String? path);

  Future<void> addSlide(Slide slide, {int at = 0});
  Future<void> updateSlide(Slide slide);
  Future<void> removeSlide(Slide slide);
  Future<void> moveSlide({required int from, required int to});

  Stream<Deck?> watch();
}
