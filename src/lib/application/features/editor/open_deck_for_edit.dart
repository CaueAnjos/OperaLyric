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

final class OpenDeckForEditUnsavedChanges extends OpenDeckForEditResult {
  final Deck editing;

  OpenDeckForEditUnsavedChanges({required this.editing});
}

final class OpenDeckForEditSuccess extends OpenDeckForEditResult {
  Deck deck;

  OpenDeckForEditSuccess({required this.deck});
}

final class OpenDeckForEditCancelled extends OpenDeckForEditResult {}

final class OpenDeckForEditCouldNotLoad extends OpenDeckForEditResult {
  Deck tryingToLoad;
  DeckLoaderResult reason;
  IDeckLoader loader;

  OpenDeckForEditCouldNotLoad({
    required this.reason,
    required this.tryingToLoad,
    required this.loader,
  });
}

final class OpenDeckForEditNotExist extends OpenDeckForEditResult {
  final Deck deck;

  OpenDeckForEditNotExist({required this.deck});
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
      return OpenDeckForEditUnsavedChanges(
        editing: editorController.currentlyEditing!,
      );
    }

    final deck = await _pickOrUseDeck(request);
    if (deck == null) {
      return OpenDeckForEditCancelled();
    }

    final loader = request.loader;

    final loadResult = await loader.load(deck);

    if (loadResult case DeckLoaderSuccess successLoad) {
      editorController.currentlyEditing = successLoad.loaded;
      return OpenDeckForEditSuccess(deck: successLoad.loaded);
    }

    return OpenDeckForEditCouldNotLoad(
      reason: loadResult,
      tryingToLoad: deck,
      loader: loader,
    );
  }
}
