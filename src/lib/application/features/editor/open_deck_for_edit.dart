import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

part 'open_deck_for_edit.freezed.dart';

@freezed
final class OpenDeckForEditRequest(
  final EditorSession? session, [
  final Deck? deck,
]) with _$OpenDeckForEditRequest implements IRequest<OpenDeckForEditResult>;

@freezed
sealed class OpenDeckForEditResult with _$OpenDeckForEditResult {
  const factory OpenDeckForEditResult.unsavedChanges() =
      OpenDeckForEditUnsavedChanges;

  const factory OpenDeckForEditResult.success(EditorSession session) =
      OpenDeckForEditSuccess;

  const factory OpenDeckForEditResult.cancelled() = OpenDeckForEditCancelled;
}

final class OpenDeckForEditHandler({
  required final IDeckPicker deckPicker,
  final INotifier? notifier,
}) extends IRequestHandler<OpenDeckForEditRequest, OpenDeckForEditResult> {
  Future<Deck?> _pickOrUseDeck(OpenDeckForEditRequest request) async {
    final deck = request.deck ?? await deckPicker.pickOne();

    if (deck == null) {
      notifier?.snack('no deck was picked or parsed', NotificationLevel.error);
    }

    return deck;
  }

  @override
  Future<OpenDeckForEditResult> call(OpenDeckForEditRequest request) async {
    final session = request.session;
    if (session == null) {
      final deck = await _pickOrUseDeck(request);
      if (deck == null) return OpenDeckForEditResult.cancelled();
      return OpenDeckForEditResult.success(
        EditorSession(editing: deck, reference: deck),
      );
    }

    if (session.isDirty) {
      notifier?.snack('editor have unsaved changes', NotificationLevel.error);
      return OpenDeckForEditResult.unsavedChanges();
    }

    final deck = await _pickOrUseDeck(request);
    if (deck == null) return OpenDeckForEditResult.cancelled();

    return OpenDeckForEditResult.success(
      session.copyWith(editing: deck, reference: deck),
    );
  }
}
