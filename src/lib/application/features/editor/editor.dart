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
    >(() => CreateNewDeckHandler(notifier: getIt<INotifier>()));

    registerHandler<
      OpenDeckForEditRequest,
      OpenDeckForEditResult,
      OpenDeckForEditHandler
    >(
      () => OpenDeckForEditHandler(
        deckPicker: getIt<IDeckPicker>(),
        notifier: getIt<INotifier>(),
      ),
    );

    registerHandler<
      SelectDeckForEditRequest,
      SelectDeckForEditResult,
      SelectDeckForEditHandler
    >(() => SelectDeckForEditHandler());

    registerHandler<
      CloseEditorSessionRequest,
      CloseEditorSessionResult,
      CloseEditorSessionHandler
    >(() => CloseEditorSessionHandler(notifier: getIt<INotifier>()));

    registerHandler<
      RemoveSlideFromEditRequest,
      RemoveSlideFromEditResult,
      RemoveSlideFromEditHandler
    >(() => RemoveSlideFromEditHandler(notifier: getIt<INotifier>()));

    registerHandler<SaveDeckRequest, SaveDeckResult, SaveDeckHandler>(
      () => SaveDeckHandler(
        deckPicker: getIt<IDeckPicker>(),
        deckRepository: getIt<IDeckRepository>(),
        logger: getIt<Logger>(),
        notifier: getIt<INotifier>(),
      ),
    );
  }
}
