import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/infra/infra.dart';
import 'package:operalyric/presentation/presentation.dart';

void main() {
  group('EditorBloc', () {
    late EditorBloc bloc;
    late Mediator mediator;
    late EditorController controller;

    setUp(() {
      mediator = Mediator(Pipeline());

      controller = EditorController();
      controller.currentlyEditing = Deck.starterDeck;

      bloc = EditorBloc(editorController: controller, mediator: mediator);
    });

    blocTest(
      'on EditorAddSlide should add a slide',
      build: () => bloc,
      act: (bloc) => bloc.add(
        EditorAddSlide(
          at: 0,
          toAdd: const Slide(
            id: 'd54ddddd-c19d-4497-8c7e-e4c70ba494ab',
            title: 'NEW',
            body: 'NEW',
            layout: SlideLayout.title,
            theme: SlideTheme.coral,
          ),
        ),
      ),
      expect: () => [
        isA<EditorSession>().having(
          (d) => d.editing.slides[0],
          'first slide',
          equals(
            const Slide(
              id: 'd54ddddd-c19d-4497-8c7e-e4c70ba494ab',
              title: 'NEW',
              body: 'NEW',
              layout: SlideLayout.title,
              theme: SlideTheme.coral,
            ),
          ),
        ),
      ],
    );

    blocTest(
      'on EditorRemoveSlide should remove a slide',
      build: () => bloc,
      act: (bloc) =>
          bloc.add(EditorRemoveSlide(toRemove: Deck.starterDeck.slides.first)),
      expect: () => [
        isA<EditorSession>().having(
          (d) => d.editing.slides,
          'slides',
          isNot(contains(Deck.starterDeck.slides.first)),
        ),
      ],
    );

    blocTest(
      'on EditorUpdateSlide should remove a slide',
      build: () => bloc,
      act: (bloc) => bloc.add(
        EditorUpdateSlide(
          toUpdate: Deck.starterDeck.slides.first.copyWith(
            title: 'updated title',
          ),
        ),
      ),
      expect: () => [
        isA<EditorSession>().having(
          (d) => d.editing.slides,
          'slides',
          isNot(contains(Deck.starterDeck.slides.first)),
        ),
      ],
    );

    blocTest(
      'on EditorMoveSlide should move a slide',
      build: () => bloc,
      act: (bloc) => bloc.add(EditorMoveSlide(from: 0, to: 2)),
      expect: () => [
        isA<EditorSession>().having(
          (d) => d.editing.slides,
          'slides',
          contains(Deck.starterDeck.slides.first),
        ),
      ],
    );

    blocTest(
      'on EditorSelectSlide should select a slide',
      build: () => bloc,
      act: (bloc) =>
          bloc.add(EditorSelectSlide(selected: Deck.starterDeck.slides[3])),
      expect: () => [
        isA<EditorSession>().having(
          (d) => d.selected,
          'selected',
          equals(Deck.starterDeck.slides[3]),
        ),
      ],
    );
  });
}
