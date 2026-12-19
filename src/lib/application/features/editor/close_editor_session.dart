import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

part 'close_editor_session.freezed.dart';

@freezed
final class CloseEditorSessionRequest()
    with _$CloseEditorSessionRequest
    implements IRequest<CloseEditorSessionResult>;

@freezed
sealed class CloseEditorSessionResult with _$CloseEditorSessionResult {
  const factory CloseEditorSessionResult.success() = CloseEditorSessionSuccess;

  const factory CloseEditorSessionResult.unsavedChanges({
    required Deck editing,
  }) = CloseEditorSessionUnsavedChanges;
}

final class CloseEditorSessionHandler({
  required final IEditorController editorController,
}) implements
    IRequestHandler<CloseEditorSessionRequest, CloseEditorSessionResult> {
  @override
  Future<CloseEditorSessionResult> call(
    CloseEditorSessionRequest request,
  ) async {
    if (editorController.haveUnsavedChanges) {
      return CloseEditorSessionResult.unsavedChanges(
        editing: editorController.currentlyEditing!,
      );
    }

    editorController.currentlyEditing = null;

    return CloseEditorSessionResult.success();
  }
}
