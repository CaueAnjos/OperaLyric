import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

sealed class PlaylistEvent;

final class _PlaylistSubscribe extends PlaylistEvent;

final class PlaylistImport extends PlaylistEvent;

final class PlaylistAdd extends PlaylistEvent {
  PlaylistAdd({required this.toAdd});

  final Deck toAdd;
}

final class PlaylistReorder extends PlaylistEvent {
  PlaylistReorder({required this.from, required this.to});

  final int from;
  final int to;
}

final class PlaylistRemove extends PlaylistEvent {
  PlaylistRemove({required this.toRemove});

  final Deck toRemove;
}

final class PlaylistClear extends PlaylistEvent;

final class PlaylistPresent extends PlaylistEvent;

final class PlaylistEdit({required final Deck toEdit}) extends PlaylistEvent;

final class PlaylistBloc extends Bloc<PlaylistEvent, List<Deck>> {
  final Mediator mediator;
  final IPlaylistRepository playlistRepository;

  PlaylistBloc({required this.mediator, required this.playlistRepository})
    : super(playlistRepository.playlist) {
    on<_PlaylistSubscribe>(
      (event, emit) =>
          emit.forEach(playlistRepository.watch(), onData: (state) => state),
    );

    on<PlaylistImport>((event, emit) async {
      await mediator.send(ImportDecksToPlaylistRequest());
    });

    on<PlaylistAdd>((event, emit) async {
      await mediator.send(AddDeckToPlaylistCommand(toAdd: event.toAdd));
    });

    on<PlaylistReorder>((event, emit) async {
      await mediator.send(
        ReorderPlaylistRequest(from: event.from, to: event.to),
      );
    });

    on<PlaylistRemove>((event, emit) async {
      await mediator.send(
        RemoveDeckFromPlaylistRequest(toRemove: event.toRemove),
      );
    });

    on<PlaylistClear>((event, emit) async {
      await mediator.send(ClearPlaylistRequest());
    });

    on<PlaylistEdit>((event, emit) async {
      await mediator.send(SelectDeckForEditRequest(toEdit: event.toEdit));
    });

    add(_PlaylistSubscribe());
  }
}
