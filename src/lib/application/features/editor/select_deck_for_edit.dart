import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

part 'select_deck_for_edit.freezed.dart';

@freezed
final class SelectDeckForEditRequest(
  final EditorSession? session, {
  required final Deck toEdit,
}) with _$SelectDeckForEditRequest implements IRequest<SelectDeckForEditResult>;

@freezed
sealed class SelectDeckForEditResult with _$SelectDeckForEditResult {
  const factory SelectDeckForEditResult.success(EditorSession session) =
      SelectDeckForEditSuccess;

  const factory SelectDeckForEditResult.unsavedChanges() =
      SelectDeckForEditUnsavedChanges;
}

final class SelectDeckForEditHandler
    implements
        IRequestHandler<SelectDeckForEditRequest, SelectDeckForEditResult> {
  @override
  Future<SelectDeckForEditResult> call(SelectDeckForEditRequest request) async {
    final session = request.session;
    if (session != null && session.isDirty) {
      return SelectDeckForEditResult.unsavedChanges();
    }

    return SelectDeckForEditResult.success(
      EditorSession(editing: request.toEdit),
    );
  }
}
