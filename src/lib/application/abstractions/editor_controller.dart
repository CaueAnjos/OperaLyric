import 'package:operalyric/domain/domain.dart';

abstract interface class IEditorController {
  Deck? currentlyEditing;

  bool get isEditing => currentlyEditing != null;
  bool get isDirty;

  Future<void> saveChanges();

  Future<void> addSlide(Slide slide);
  Future<void> updateSlide(Slide slide);
  Future<void> removeSlide(Slide slide);

  Stream<Deck?> watch();
  Stream<Slide?> watchSlide(Slide slide);
}
