import 'package:bloc_test/bloc_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mediatr/mediatr.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/bootstrap.dart';
import 'package:operalyric/domain/entities/deck.dart';
import 'package:operalyric/presentation/presentation.dart';

final class MockDeckPiker extends Mock implements IDeckPicker {}

void main() {
  group('PlaylistBloc empty', () {
    WidgetsFlutterBinding.ensureInitialized();

    late Mediator mediator;
    late IPlaylistRepository playlistRepository;
    late PlaylistBloc playlistBloc;

    setUp(() async {
      await bootstrap();

      mediator = GetIt.instance<Mediator>();
      playlistRepository = GetIt.instance<IPlaylistRepository>();

      playlistBloc = PlaylistBloc(
        mediator: mediator,
        playlistRepository: playlistRepository,
      );
    });

    blocTest(
      'on PlaylistAdd should add to playlist',
      build: () => playlistBloc,
      setUp: () {
        final mockDeckPicker = MockDeckPiker();
        when(() => mockDeckPicker.pick()).thenAnswer(
          (_) => Future.value(const [
            Deck(
              id: '91b94e6f-d313-433b-86a9-3c3b76864a01',
              filePath: null,
              slides: [],
            ),
          ]),
        );

        GetIt.instance.unregister<IDeckPicker>();
        GetIt.instance.registerSingleton<IDeckPicker>(mockDeckPicker);
      },
      act: (bloc) => bloc.add(
        PlaylistAdd(
          toAdd: const Deck(
            id: '91b94e6f-d313-433b-86a9-3c3b76864a01',
            filePath: null,
            slides: [],
          ),
        ),
      ),
      expect: () => [isNotEmpty],
    );
  });
}
