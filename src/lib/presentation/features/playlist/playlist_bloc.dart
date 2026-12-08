import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

sealed class PlaylistEvent {}

final class PlaylistImport extends PlaylistEvent {}

final class PlaylistAdd extends PlaylistEvent {
  PlaylistAdd({required this.toAdd});

  final Deck toAdd;
}

final class PlaylistReorder extends PlaylistEvent {
  PlaylistReorder({
    required this.from,
    required this.to,
  });

  final int from;
  final int to;
}

final class PlaylistRemove extends PlaylistEvent {
  PlaylistRemove({required this.toRemove});

  final EntityId toRemove;
}

final class PlaylistClear extends PlaylistEvent {}

final class PlaylistPresent extends PlaylistEvent {}

final class PlaylistEdit extends PlaylistEvent {}

final class PlaylistBloc extends Bloc<PlaylistEvent, List<Deck>> {
  Future<void> reloadState(Emitter<List<Deck>> emit) async {
    emit(List.unmodifiable(
      await GetIt.instance<IPlaylistRepository>().getAll(),
    ));
  }

  PlaylistBloc() : super([]) {
    on<PlaylistImport>((event, emit) async {
      await GetIt.instance<Mediator>().send(
        ImportDecksToPlaylistCommand(),
      );

      await reloadState(emit);
    });

    on<PlaylistAdd>((event, emit) async {
      await GetIt.instance<Mediator>().send(
        AddDeckToPlaylistCommand(toAdd: event.toAdd),
      );

      await reloadState(emit);
    });

    on<PlaylistReorder>((event, emit) async {
      await GetIt.instance<Mediator>().send(
        ReorderPlaylistRequest(
          from: event.from,
          to: event.to,
        ),
      );

      await reloadState(emit);
    });

    on<PlaylistRemove>((event, emit) async {
      await GetIt.instance<Mediator>().send(
        RemoveDeckFromPlaylistRequest(toRemove: event.toRemove),
      );

      await reloadState(emit);
    });

    on<PlaylistClear>((event, emit) async {
      await GetIt.instance<Mediator>().send(
        ClearPlaylistCommand(),
      );

      await reloadState(emit);
    });
  }
}
