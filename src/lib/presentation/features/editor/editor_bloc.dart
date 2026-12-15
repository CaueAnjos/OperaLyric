import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/infra/infra.dart';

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

final class EditorAddSlide({required final Slide toAdd, final int at = 0})
    extends EditorEvent;

final class EditorRemoveSlide({required final Slide toRemove})
    extends EditorEvent;

final class EditorUpdateSlide({required final Slide toUpdate})
    extends EditorEvent;

final class EditorMoveSlide({
  required final Slide toMove,
  required final int toPosition,
}) extends EditorEvent;

final class EditorBloc({required final EditorController editorController})
    extends Bloc<EditorEvent, EditorSession?> {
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

    on<EditorAddSlide>(
      (event, emit) => editorController.addSlide(event.toAdd, at: event.at),
    );

    on<EditorRemoveSlide>(
      (event, emit) => editorController.removeSlide(event.toRemove),
    );

    on<EditorUpdateSlide>(
      (event, emit) => editorController.updateSlide(event.toUpdate),
    );

    on<EditorMoveSlide>(
      (event, emit) =>
          editorController.moveSlide(event.toMove, to: event.toPosition),
    );

    on<EditorSelectSlide>(
      (event, emit) => editorController.selected = event.selected,
    );

    add(_EditorSubscribe());
  }
}
