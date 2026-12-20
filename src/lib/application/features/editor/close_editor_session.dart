import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

part 'close_editor_session.freezed.dart';

@freezed
final class CloseEditorSessionRequest(
  final EditorSession session, {
  final bool force = false,
}) with _$CloseEditorSessionRequest
    implements IRequest<CloseEditorSessionResult>;

@freezed
sealed class CloseEditorSessionResult with _$CloseEditorSessionResult {
  const factory CloseEditorSessionResult.success() = CloseEditorSessionSuccess;

  const factory CloseEditorSessionResult.unsavedChanges() =
      CloseEditorSessionUnsavedChanges;
}

final class CloseEditorSessionHandler({final INotifier? notifier})
    implements
        IRequestHandler<CloseEditorSessionRequest, CloseEditorSessionResult> {
  @override
  Future<CloseEditorSessionResult> call(
    CloseEditorSessionRequest request,
  ) async {
    if (request.force) {
      notifier?.snack('Unsaved progress was lost.');
      return CloseEditorSessionResult.success();
    }

    if (request.session.isDirty) {
      notifier?.snack('There are unsaved changes. Please save before closing.');

      return CloseEditorSessionResult.unsavedChanges();
    }

    return CloseEditorSessionResult.success();
  }
}
