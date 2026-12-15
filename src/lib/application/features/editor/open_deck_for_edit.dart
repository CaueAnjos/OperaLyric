import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

part 'open_deck_for_edit.freezed.dart';

@freezed
final class OpenDeckForEditRequest({final Deck? deck})
    with _$OpenDeckForEditRequest
    implements IRequest<OpenDeckForEditResult>;

@freezed
sealed class OpenDeckForEditResult with _$OpenDeckForEditResult {
  const factory OpenDeckForEditResult.unsavedChanges({required Deck editing}) =
      OpenDeckForEditUnsavedChanges;

  const factory OpenDeckForEditResult.success() = OpenDeckForEditSuccess;

  const factory OpenDeckForEditResult.cancelled({required String reason}) =
      OpenDeckForEditCancelled;
}

final class OpenDeckForEditHandler({
  required final IEditorController editorController,
  required final IDeckPicker deckPicker,
}) extends IRequestHandler<OpenDeckForEditRequest, OpenDeckForEditResult> {
  Future<Deck?> _pickOrUseDeck(OpenDeckForEditRequest request) async {
    return request.deck ?? await deckPicker.pickOne();
  }

  @override
  Future<OpenDeckForEditResult> call(OpenDeckForEditRequest request) async {
    if (editorController.haveUnsavedChanges) {
      return OpenDeckForEditResult.unsavedChanges(
        editing: editorController.currentlyEditing!,
      );
    }

    final deck = await _pickOrUseDeck(request);
    if (deck == null) {
      return OpenDeckForEditResult.cancelled(
        reason: 'no deck was provided or picked',
      );
    }

    editorController.currentlyEditing = deck;
    return OpenDeckForEditResult.success();
  }
}
