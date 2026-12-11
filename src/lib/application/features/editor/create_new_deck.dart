import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

final class CreateNewDeckRequest extends IRequest<CreateNewDeckResult> {}

sealed class CreateNewDeckResult {}

final class CreateNewDeckResultSuccess extends CreateNewDeckResult {}

final class CreateNewDeckResultUnsavedChanges extends CreateNewDeckResult {
  Deck editing;

  CreateNewDeckResultUnsavedChanges({required this.editing});
}

final class CreateNewDeckHandler
    extends IRequestHandler<CreateNewDeckRequest, CreateNewDeckResult> {
  CreateNewDeckHandler({required this.editorController});

  final IEditorController editorController;

  @override
  Future<CreateNewDeckResult> call(CreateNewDeckRequest request) async {
    if (editorController.isEditing &&
        editorController.currentlyEditing!.dirty) {
      return CreateNewDeckResultUnsavedChanges(
        editing: editorController.currentlyEditing!,
      );
    }

    editorController.currentlyEditing = Deck();

    return CreateNewDeckResultSuccess();
  }
}
