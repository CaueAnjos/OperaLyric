import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/presentation/presentation.dart';

export 'deck_view.dart';
export 'editor_bloc.dart';
export 'editor_page.dart';
export 'inspector.dart';
export 'slide_editor.dart';
export 'waiting_to_edit.dart';

extension EditorBlocs on GetIt {
  void registerEditorBlocs() {
    registerFactory<EditorBloc>(
      () => EditorBloc(
        mediator: this<Mediator>(),
        deckRepository: this<IDeckRepository>(),
        logger: this<Logger>(),
      ),
    );
  }
}
