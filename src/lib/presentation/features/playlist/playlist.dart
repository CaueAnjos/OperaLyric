import 'package:get_it/get_it.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/presentation/presentation.dart';

export 'playlist_bloc.dart';
export 'playlist_header.dart';
export 'playlist_page.dart';
export 'playlist_tile.dart';
export 'playlist_view.dart';

extension PlaylistBlocs on GetIt {
  void registerPlaylistBlocs() {
    registerFactory<PlaylistBloc>(
      () => PlaylistBloc(mediator: this<Mediator>()),
    );
  }
}
