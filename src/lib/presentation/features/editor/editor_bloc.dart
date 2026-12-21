import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:uuid/v4.dart';

sealed class EditorEvent;

final class EditorSelectSlide({required final Slide selected})
    extends EditorEvent;

final class EditorCloseSession({final bool force = false}) extends EditorEvent;

final class EditorSaveChanges({
  final bool shouldSelect = false,
  final bool quiet = false,
}) extends EditorEvent;

final class EditorAddSlide({
  final Slide? toAdd,
  final int at = 0,
  final Slide? reference,
}) extends EditorEvent;

final class EditorRemoveSlide({required final Slide toRemove})
    extends EditorEvent;

final class EditorUpdateSlide({required final Slide toUpdate})
    extends EditorEvent;

final class EditorOpenDeck([final Deck? toOpen]) extends EditorEvent;

final class EditorCreateNewDeck() extends EditorEvent;

final class EditorMoveSlide({required final int from, required final int to})
    extends EditorEvent;

final class EditorSetAutoSave(final bool active) extends EditorEvent;

final class EditorBloc({
  required final Mediator mediator,
  required final IDeckRepository deckRepository,
  final Logger? logger,
}) extends Bloc<EditorEvent, EditorSession?> {
  this : super(null) {
    Timer.periodic(const Duration(seconds: 40), (timer) {
      if (state?.autoSave == true) add(EditorSaveChanges(quiet: true));
    });

    on<EditorSetAutoSave>(
      (event, emit) => emit(state?.copyWith(autoSave: event.active)),
    );

    // WARNING: These events should have your own use cases
    on<EditorAddSlide>((event, emit) {
      EditorSession? session = state;
      if (session == null) return;

      final toAdd =
          event.toAdd ??
          Slide(
            id: UuidV4().generate(),
            title: 'Untitled',
            body: '',
            layout: event.reference?.layout ?? SlideLayout.title,
            theme: event.reference?.theme ?? SlideTheme.midnight,
          );

      session = session.copyWith.editing(
        slides: [...session.editing.slides]..insert(event.at, toAdd),
      );

      emit(session);
    });

    on<EditorUpdateSlide>((event, emit) {
      EditorSession? session = state;
      if (session == null) return;

      session = session.copyWith.editing(
        slides: [
          ...session.editing.slides.map(
            (s) => s.id == event.toUpdate.id ? event.toUpdate : s,
          ),
        ],
      );
      emit(session);
    });

    on<EditorMoveSlide>((event, emit) {
      EditorSession? session = state;
      if (session == null) return;

      final newSlides = [...session.editing.slides];
      final moved = newSlides.removeAt(event.from);
      newSlides.insert(event.to, moved);
      session = session.copyWith.editing(slides: newSlides);

      emit(session);
    });

    on<EditorSelectSlide>((event, emit) {
      EditorSession? session = state;
      if (session == null) return;

      final newSelectedIndex = session.editing.slides.indexOf(event.selected);

      if (newSelectedIndex < 0) {
        logger?.w(
          '[EditorBloc:EditorSelectSlide]: An attempt was made to select a slide that is not part of the session.',
        );
      }

      emit(
        session.copyWith(
          selectedIndex: newSelectedIndex < 0 ? 0 : newSelectedIndex,
        ),
      );
    });

    on<EditorRemoveSlide>((event, emit) async {
      final session = state;
      if (session == null) return;

      final response = await mediator.send(
        RemoveSlideFromEditRequest(session, toRemove: event.toRemove),
      );

      if (response case RemoveSlideFromEditSuccess success) {
        emit(success.session);
      }
    });

    on<EditorOpenDeck>((event, emit) async {
      final response = await mediator.send(
        OpenDeckForEditRequest(state, event.toOpen),
      );

      if (response case OpenDeckForEditSuccess success) {
        emit(success.session);
      }
    });

    on<EditorCreateNewDeck>((event, emit) async {
      final response = await mediator.send(CreateNewDeckRequest(state));

      if (response case CreateNewDeckSuccess success) {
        emit(success.session);
      }
    });

    on<EditorSaveChanges>((event, emit) async {
      final session = state;
      if (session == null) return;

      final response = await mediator.send(
        SaveDeckRequest(
          session,
          shouldSelect: event.shouldSelect,
          quiet: event.quiet,
        ),
      );

      if (response case SaveDeckSuccess success) {
        emit(success.session);
      }
    });

    on<EditorCloseSession>((event, emit) async {
      final session = state;
      if (session == null) return;

      final response = await mediator.send(
        CloseEditorSessionRequest(session, force: event.force),
      );

      if (response is CloseEditorSessionSuccess) {
        emit(null);
      }
    });
  }
}
