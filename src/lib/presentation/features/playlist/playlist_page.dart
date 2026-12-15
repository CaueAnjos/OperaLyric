import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/presentation/presentation.dart';

final class PlaylistPage extends StatelessWidget {
  const PlaylistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PlaylistBloc(
        mediator: GetIt.instance<Mediator>(),
        playlistRepository: GetIt.instance<IPlaylistRepository>(),
      ),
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
