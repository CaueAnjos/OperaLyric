import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

part 'select_deck_for_edit.freezed.dart';

@freezed
final class SelectDeckForEditRequest({required final Deck toEdit})
    with _$SelectDeckForEditRequest
    implements IRequest<SelectDeckForEditResult>;

@freezed
sealed class SelectDeckForEditResult with _$SelectDeckForEditResult {
  const factory SelectDeckForEditResult.success() = SelectDeckForEditSuccess;

  const factory SelectDeckForEditResult.unsavedChanges({
    required Deck editing,
  }) = SelectDeckForEditUnsavedChanges;
}

final class SelectDeckForEditHandler({
  required final IEditorController editorController,
}) implements
    IRequestHandler<SelectDeckForEditRequest, SelectDeckForEditResult> {
  @override
  Future<SelectDeckForEditResult> call(SelectDeckForEditRequest request) async {
    if (editorController.haveUnsavedChanges) {
      return SelectDeckForEditResult.unsavedChanges(
        editing: editorController.currentlyEditing!,
      );
    }

    editorController.currentlyEditing = request.toEdit;

    return SelectDeckForEditResult.success();
  }
}
