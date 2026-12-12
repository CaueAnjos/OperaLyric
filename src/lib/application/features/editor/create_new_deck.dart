import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

final class CreateNewDeckRequest extends IRequest<CreateNewDeckResult> {}

sealed class CreateNewDeckResult {}

final class CreateNewDeckSuccess extends CreateNewDeckResult {}

final class CreateNewDeckUnsavedChanges extends CreateNewDeckResult {
  Deck editing;

  CreateNewDeckUnsavedChanges({required this.editing});
}

final class CreateNewDeckHandler
    extends IRequestHandler<CreateNewDeckRequest, CreateNewDeckResult> {
  CreateNewDeckHandler({required this.editorController});

  final IEditorController editorController;

  @override
  Future<CreateNewDeckResult> call(CreateNewDeckRequest request) async {
    if (editorController.isEditing &&
        editorController.currentlyEditing!.dirty) {
      return CreateNewDeckUnsavedChanges(
        editing: editorController.currentlyEditing!,
      );
    }

    editorController.currentlyEditing = Deck();

    return CreateNewDeckSuccess();
  }
}
