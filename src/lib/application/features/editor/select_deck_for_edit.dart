import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

final class SelectDeckForEditRequest extends IRequest<SelectDeckForEditResult> {
  final Deck toEdit;

  SelectDeckForEditRequest({required this.toEdit});
}

sealed class SelectDeckForEditResult {}

final class SelectDeckForEditSuccess extends SelectDeckForEditResult {}

final class SelectDeckForEditUnsavedChanges extends SelectDeckForEditResult {
  Deck editing;

  SelectDeckForEditUnsavedChanges({required this.editing});
}

final class SelectDeckForEditHandler
    extends IRequestHandler<SelectDeckForEditRequest, SelectDeckForEditResult> {
  SelectDeckForEditHandler({required this.editorController});

  final IEditorController editorController;

  @override
  Future<SelectDeckForEditResult> call(SelectDeckForEditRequest request) async {
    if (editorController.isEditing &&
        editorController.currentlyEditing!.dirty) {
      return SelectDeckForEditUnsavedChanges(
          editing: editorController.currentlyEditing!);
    }

    editorController.currentlyEditing = request.toEdit;

    return SelectDeckForEditSuccess();
  }
}
