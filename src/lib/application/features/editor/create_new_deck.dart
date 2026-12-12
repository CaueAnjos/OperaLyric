import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

final class CreateNewDeckRequest extends IRequest<CreateNewDeckResult> {}

sealed class CreateNewDeckResult {}

final class CreateNewDeckSuccess extends CreateNewDeckResult {}

final class CreateNewDeckUnsavedChanges extends CreateNewDeckResult {
  Deck editing;

  CreateNewDeckUnsavedChanges({required this.editing});
}

final class CreateNewDeckHandler
    extends IRequestHandler<CreateNewDeckRequest, CreateNewDeckResult> {
  CreateNewDeckHandler({required this.editorController});

  final IEditorController editorController;

  @override
  Future<CreateNewDeckResult> call(CreateNewDeckRequest request) async {
    if (editorController.isEditing && editorController.isDirty) {
      return CreateNewDeckUnsavedChanges(
        editing: editorController.currentlyEditing!,
      );
    }

    editorController.currentlyEditing = const Deck(
      id: '130436bd-9718-41b7-862e-ef023437cd3f',
      filePath: null,
      slides: [
        Slide(
          id: 'f668991b-3a59-48fa-b6e0-65397d7e03df',
          title: 'Untitled',
          body: '',
          layout: 'title',
          theme: SlideTheme.coral,
        ),
      ],
    );

    return CreateNewDeckSuccess();
  }
}
