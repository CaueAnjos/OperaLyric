import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/presentation/presentation.dart';

final class EditorPage extends StatelessWidget {
  const EditorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EditorBloc(
        editorController: GetIt.instance<IEditorController>(),
        mediator: GetIt.instance<Mediator>(),
      ),
      child: BlocSelector<EditorBloc, EditorSession?, bool>(
        selector: (session) => session != null,
        builder: (context, hasSession) => hasSession
            ? Column(
                spacing: 10,
                children: [
                  SlideEditor(),
                  SizedBox(height: 300, child: DeckView()),
                ],
              )
            : WaitingToEdit(),
      ),
    );
  }
}
