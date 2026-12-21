import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

part 'remove_slide_from_edit.freezed.dart';

@freezed
final class RemoveSlideFromEditRequest(
  final EditorSession session, {
  final PresentationSession? presentationSession,
  required final Slide toRemove,
  final Deck? reference,
}) with _$RemoveSlideFromEditRequest
    implements IRequest<RemoveSlideFromEditResult>;

@freezed
sealed class RemoveSlideFromEditResult with _$RemoveSlideFromEditResult {
  const factory RemoveSlideFromEditResult.success(EditorSession session) =
      RemoveSlideFromEditSuccess;

  const factory RemoveSlideFromEditResult.cancelled() =
      RemoveSlideFromEditCancelled;

  const factory RemoveSlideFromEditResult.beingPresented() =
      RemoveSlideFromEditBeingPresented;
}

final class RemoveSlideFromEditHandler({final INotifier? notifier})
    implements
        IRequestHandler<RemoveSlideFromEditRequest, RemoveSlideFromEditResult> {
  int? _newSelection(EditorSession session, Slide toRemove) {
    final slides = session.editing.slides;
    final index = slides.indexOf(toRemove);

    return switch (index) {
      > 0 => index - 1,
      0 => slides.length > 1 ? 0 : null,
      _ => 0,
    };
  }

  @override
  Future<RemoveSlideFromEditResult> call(
    RemoveSlideFromEditRequest request,
  ) async {
    if (request.presentationSession?.current == request.toRemove) {
      notifier?.snack('This slide is currently being presented');
      return RemoveSlideFromEditResult.beingPresented();
    }

    if (request.toRemove == request.session.selected) {
      final newSelectedIndex = _newSelection(request.session, request.toRemove);
      if (newSelectedIndex == null) {
        notifier?.snack("Deck can't be empty. Try force closing.");
        return RemoveSlideFromEditResult.cancelled();
      }

      request = request.copyWith.session(selectedIndex: newSelectedIndex);
    }

    final newSession = request.session.copyWith.editing(
      slides: [
        ...request.session.editing.slides.where((s) => s != request.toRemove),
      ],
    );
    return RemoveSlideFromEditResult.success(
      newSession.copyWith(isDirty: newSession.editing != request.reference),
    );
  }
}
