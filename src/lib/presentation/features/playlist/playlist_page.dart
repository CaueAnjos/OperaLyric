import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:operalyric/presentation/presentation.dart';

final class PlaylistPage extends StatelessWidget {
  const PlaylistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          GetIt.instance<PlaylistBloc>()
            ..editorSession = context.read<EditorBloc>().state,
      child: Column(
        children: [
          PlaylistHeader(),
          SizedBox(height: 5),
          Expanded(child: PlaylistView()),
        ],
      ),
    );
  }
}
