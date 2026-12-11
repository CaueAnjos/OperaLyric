import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

final class OpenDeckForEditRequest extends IRequest<OpenDeckForEditResult> {
  OpenDeckForEditRequest({
    required this.loader,
    this.deck,
  });

  final Deck? deck;
  final IDeckLoader loader;
}

sealed class OpenDeckForEditResult {}

final class OpenDeckForEditResultUnsavedChanges extends OpenDeckForEditResult {
  final Deck editing;

  OpenDeckForEditResultUnsavedChanges({required this.editing});
}

final class OpenDeckForEditResultSuccess extends OpenDeckForEditResult {
  Deck deck;

  OpenDeckForEditResultSuccess({required this.deck});
}

final class OpenDeckForEditResultCancelled extends OpenDeckForEditResult {}

final class OpenDeckForEditResultCouldNotLoad extends OpenDeckForEditResult {
  String reason;
  Deck deck;
  IDeckLoader loader;

  OpenDeckForEditResultCouldNotLoad({
    required this.reason,
    required this.deck,
    required this.loader,
  });
}

final class OpenDeckForEditResultNotExist extends OpenDeckForEditResult {
  final Deck deck;

  OpenDeckForEditResultNotExist({required this.deck});
}

final class OpenDeckForEditHandler
    extends IRequestHandler<OpenDeckForEditRequest, OpenDeckForEditResult> {
  OpenDeckForEditHandler({
    required this.editorController,
    required this.deckPicker,
  });

  final IEditorController editorController;
  final IDeckPicker deckPicker;

  Future<Deck?> _pickOrUseDeck(OpenDeckForEditRequest request) async {
    return request.deck ?? await deckPicker.pickOne();
  }

  @override
  Future<OpenDeckForEditResult> call(OpenDeckForEditRequest request) async {
    if (editorController.isEditing &&
        editorController.currentlyEditing!.dirty) {
      return OpenDeckForEditResultUnsavedChanges(
        editing: editorController.currentlyEditing!,
      );
    }

    final deck = await _pickOrUseDeck(request);
    if (deck == null) {
      return OpenDeckForEditResultCancelled();
    }

    final loader = request.loader;

    final loadedDeck = await loader.load(deck);
    if (!loadedDeck.loaded) {
      return OpenDeckForEditResultCouldNotLoad(
        reason: loader.error,
        deck: deck,
        loader: loader,
      );
    }

    editorController.currentlyEditing = loadedDeck;

    return OpenDeckForEditResultSuccess(deck: loadedDeck);
  }
}
