import 'package:bloc_test/bloc_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/bootstrap.dart';
import 'package:operalyric/domain/entities/deck.dart';
import 'package:operalyric/presentation/presentation.dart';
import 'package:uuid/v4.dart';

void main() {
  group('PlaylistBloc', () {
    WidgetsFlutterBinding.ensureInitialized();

    late Mediator mediator;
    late IPlaylistRepository playlistRepository;
    late PlaylistBloc playlistBloc;
    late List<Deck> decks;

    setUp(() async {
      await bootstrap();

      mediator = GetIt.instance<Mediator>();
      playlistRepository = GetIt.instance<IPlaylistRepository>();

      decks = List.generate(
        10,
        (i) => Deck(id: UuidV4().generate(), filePath: null, slides: []),
      );
      playlistRepository.addDecks(List.unmodifiable(decks));

      playlistBloc = PlaylistBloc(
        mediator: mediator,
        playlistRepository: playlistRepository,
      );
    });

    blocTest(
      'on PlaylistRemove should remove to playlist',
      build: () => playlistBloc,
      act: (bloc) => bloc.add(PlaylistRemove(toRemove: decks[3])),
      expect: () => [decks.where((d) => d.id != decks[3].id)],
    );

    blocTest(
      'on PlaylistClear should clear playlist',
      build: () => playlistBloc,
      act: (bloc) => bloc.add(PlaylistClear()),
      expect: () => [[]],
    );

    blocTest(
      'on PlaylistReorder should reorder playlist',
      build: () => playlistBloc,
      act: (bloc) => bloc.add(PlaylistReorder(from: 0, to: 1)),
      expect: () {
        final moved = decks.removeAt(0);
        decks.insert(1, moved);
        return [decks];
      },
    );
  });
}
