import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

sealed class PlaylistEvent;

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

final class PlaylistBloc extends Bloc<PlaylistEvent, Playlist> {
  final Mediator mediator;
  PlaylistBloc({required this.mediator}) : super(Playlist(name: 'default')) {
    on<PlaylistAdd>((event, emit) async {
      emit(state.copyWith(list: [...state.list, event.toAdd]));
    });

    on<PlaylistReorder>((event, emit) async {
      final list = [...state.list];
      final removed = list.removeAt(event.from);
      list.insert(event.to, removed);

      emit(state.copyWith(list: list));
    });

    on<PlaylistImport>((event, emit) async {
      final response = await mediator.send(ImportDecksToPlaylistRequest(state));
      if (response case ImportDecksToPlaylistSuccess success) {
        emit(success.playlist);
      }
    });

    on<PlaylistRemove>((event, emit) async {
      final response = await mediator.send(
        RemoveDeckFromPlaylistRequest(state, event.toRemove),
      );
      if (response case RemoveDeckFromPlaylistSuccess success) {
        emit(success.playlist);
      }
    });

    on<PlaylistClear>((event, emit) async {
      final response = await mediator.send(ClearPlaylistRequest(state));
      if (response case ClearPlaylistSuccess success) {
        emit(success.playlist);
      }
    });

    on<PlaylistEdit>((event, emit) async {
      final response = await mediator.send(
        SelectDeckForEditRequest(null, toEdit: event.toEdit),
      );
      if (response case ClearPlaylistSuccess success) {
        emit(success.playlist);
      }
    });
  }
}
