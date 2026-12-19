import 'package:async/async.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

part 'close_editor_session.freezed.dart';

@freezed
final class CloseEditorSessionRequest({final bool force = false})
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
  required final INotifier notifier,
}) implements
    IRequestHandler<CloseEditorSessionRequest, CloseEditorSessionResult> {
  @override
  Future<CloseEditorSessionResult> call(
    CloseEditorSessionRequest request,
  ) async {
    if (request.force) {
      notifier.snack('Unsaved progress was lost');

      editorController.currentlyEditing = null;
      return CloseEditorSessionResult.success();
    }

    if (editorController.haveUnsavedChanges) {
      notifier.snack('There are unsaved changes. Please save before closing.');

      return CloseEditorSessionResult.unsavedChanges(
        editing: editorController.currentlyEditing!,
      );
    }

    editorController.currentlyEditing = null;

    return CloseEditorSessionResult.success();
  }
}
