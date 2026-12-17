import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:uuid/v4.dart';

part 'editor_bloc.freezed.dart';

@freezed
final class EditorSession({
  required final Deck editing,
  required final Slide? selected,
  required final bool isDirty,
}) with _$EditorSession;

sealed class EditorEvent;

final class _EditorSubscribe extends EditorEvent;

final class EditorSelectSlide({required final Slide selected})
    extends EditorEvent;

final class EditorAddSlide({
  final Slide? toAdd,
  final int at = 0,
  final Slide? reference,
}) extends EditorEvent;

final class EditorRemoveSlide({required final Slide toRemove})
    extends EditorEvent;

final class EditorUpdateSlide({required final Slide toUpdate})
    extends EditorEvent;

final class EditorOpenDeck() extends EditorEvent;

final class EditorCreateNewDeck() extends EditorEvent;

final class EditorMoveSlide({required final int from, required final int to})
    extends EditorEvent;

final class EditorBloc({
  required final IEditorController editorController,
  required final Mediator mediator,
}) extends Bloc<EditorEvent, EditorSession?> {
  this : super(null) {
    on<_EditorSubscribe>(
      (event, emit) => emit.forEach(
        editorController.watch(),
        onData: (deck) => deck == null
            ? null
            : EditorSession(
                editing: deck,
                selected: editorController.selected,
                isDirty: editorController.isDirty,
              ),
      ),
    );

    on<EditorAddSlide>((event, emit) {
      final toAdd =
          event.toAdd ??
          Slide(
            id: UuidV4().generate(),
            title: 'Untitled',
            body: '',
            layout: event.reference?.layout ?? SlideLayout.title,
            theme: event.reference?.theme ?? SlideTheme.midnight,
          );

      editorController.addSlide(toAdd, at: event.at);
    });

    on<EditorRemoveSlide>((event, emit) {
      if (event.toRemove.id == editorController.selected?.id) {
        final index = editorController.currentlyEditing?.slides.indexOf(
          event.toRemove,
        );

        editorController.selected = index != null && index - 1 >= 0
            ? editorController.currentlyEditing?.slides[index - 1]
            : null;
      }
      editorController.removeSlide(event.toRemove);
    });

    on<EditorUpdateSlide>(
      (event, emit) => editorController.updateSlide(event.toUpdate),
    );

    on<EditorMoveSlide>(
      (event, emit) =>
          editorController.moveSlide(from: event.from, to: event.to),
    );

    on<EditorSelectSlide>(
      (event, emit) => editorController.selected = event.selected,
    );

    on<EditorOpenDeck>(
      (event, emit) => mediator.send(OpenDeckForEditRequest()),
    );

    on<EditorCreateNewDeck>(
      (event, emit) => mediator.send(CreateNewDeckRequest()),
    );

    add(_EditorSubscribe());
  }
}
