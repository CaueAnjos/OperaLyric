import 'package:get_it/get_it.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';

export 'create_new_deck.dart';
export 'open_deck_for_edit.dart';
export 'remove_slide_from_edit.dart';
export 'select_deck_for_edit.dart';

extension EditorHandlers on Mediator {
  void registerEditorHandlers(GetIt getIt) {
    registerHandler<
      CreateNewDeckRequest,
      CreateNewDeckResult,
      CreateNewDeckHandler
    >(() => CreateNewDeckHandler(editorController: getIt<IEditorController>()));

    registerHandler<
      OpenDeckForEditRequest,
      OpenDeckForEditResult,
      OpenDeckForEditHandler
    >(
      () => OpenDeckForEditHandler(
        editorController: getIt<IEditorController>(),
        deckPicker: getIt<IDeckPicker>(),
      ),
    );

    registerHandler<
      SelectDeckForEditRequest,
      SelectDeckForEditResult,
      SelectDeckForEditHandler
    >(
      () => SelectDeckForEditHandler(
        editorController: getIt<IEditorController>(),
      ),
    );

    registerHandler<
      RemoveSlideFromEditRequest,
      RemoveSlideFromEditResult,
      RemoveSlideFromEditHandler
    >(
      () => RemoveSlideFromEditHandler(
        editorController: getIt<IEditorController>(),
        presentationController: getIt<IPresentationController>(),
      ),
    );
  }
}
