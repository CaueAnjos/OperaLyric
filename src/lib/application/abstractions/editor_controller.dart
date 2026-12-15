import 'package:operalyric/domain/domain.dart';

abstract interface class IEditorController {
  Deck? currentlyEditing;

  bool get haveUnsavedChanges => isEditing && isDirty;
  bool get isDirty;
  bool get isEditing => currentlyEditing != null;

  Future<void> saveChanges();

  Future<void> addSlide(Slide slide);
  Future<void> updateSlide(Slide slide);
  Future<void> removeSlide(Slide slide);

  Stream<Deck?> watch();
  Stream<Slide?> watchSlide(Slide slide);
}
