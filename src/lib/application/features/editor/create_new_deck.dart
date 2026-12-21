import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

part 'create_new_deck.freezed.dart';

@freezed
final class CreateNewDeckRequest([final EditorSession? session])
    with _$CreateNewDeckRequest
    implements IRequest<CreateNewDeckResult>;

@freezed
sealed class CreateNewDeckResult with _$CreateNewDeckResult {
  const factory CreateNewDeckResult.success(EditorSession session) =
      CreateNewDeckSuccess;

  const factory CreateNewDeckResult.unsavedChanges() =
      CreateNewDeckUnsavedChanges;
}

final class CreateNewDeckHandler({final INotifier? notifier})
    implements IRequestHandler<CreateNewDeckRequest, CreateNewDeckResult> {
  @override
  Future<CreateNewDeckResult> call(CreateNewDeckRequest request) async {
    const defaultDeck = Deck(
      id: '130436bd-9718-41b7-862e-ef023437cd3f',
      filePath: null,
      slides: [
        Slide(
          id: 'f668991b-3a59-48fa-b6e0-65397d7e03df',
          title: 'Untitled',
          body: '',
          layout: SlideLayout.title,
          theme: SlideTheme.graphite,
        ),
        Slide(
          id: '25fb53da-92c0-440c-8937-7cdc91bdfe40',
          body: '!Your lyrics!',
          layout: SlideLayout.lyrics,
          theme: SlideTheme.graphite,
        ),
      ],
    );

    if (request.session?.isDirty == true) {
      notifier?.snack(
        'There are unsaved changes. Please save before creating a new slide.',
      );
      return CreateNewDeckResult.unsavedChanges();
    }

    final session = const EditorSession(editing: defaultDeck, autoSave: false);

    return CreateNewDeckResult.success(session);
  }
}
