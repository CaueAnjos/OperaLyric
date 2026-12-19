import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';

export 'close_editor_session.dart';
export 'create_new_deck.dart';
export 'open_deck_for_edit.dart';
export 'remove_slide_from_edit.dart';
export 'save_deck.dart';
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
        deckPicker: getIt<IDeckPicker>(),
        editorController: getIt<IEditorController>(),
        notifier: getIt<INotifier>(),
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
      CloseEditorSessionRequest,
      CloseEditorSessionResult,
      CloseEditorSessionHandler
    >(
      () => CloseEditorSessionHandler(
        editorController: getIt<IEditorController>(),
        notifier: getIt<INotifier>(),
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

    registerHandler<SaveDeckRequest, SaveDeckResult, SaveDeckHandler>(
      () => SaveDeckHandler(
        deckPicker: getIt<IDeckPicker>(),
        deckRepository: getIt<IDeckRepository>(),
        editorController: getIt<IEditorController>(),
        logger: getIt<Logger>(),
        notifier: getIt<INotifier>(),
      ),
    );
  }
}
