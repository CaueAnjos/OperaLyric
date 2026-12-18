import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

part 'remove_slide_from_edit.freezed.dart';

@freezed
final class RemoveSlideFromEditRequest({required final Slide toRemove})
    with _$RemoveSlideFromEditRequest
    implements IRequest<RemoveSlideFromEditResult>;

@freezed
sealed class RemoveSlideFromEditResult with _$RemoveSlideFromEditResult {
  const factory RemoveSlideFromEditResult.success() =
      RemoveSlideFromEditSuccess;

  const factory RemoveSlideFromEditResult.beingPresented() =
      RemoveSlideFromEditBeingPresented;
}

final class RemoveSlideFromEditHandler({
  required final IEditorController editorController,
  required final IPresentationController presentationController,
}) implements
    IRequestHandler<RemoveSlideFromEditRequest, RemoveSlideFromEditResult> {
  Slide? _newSelection(Slide toRemove) {
    final index = editorController.currentlyEditing?.slides.indexOf(toRemove);
    final slides = editorController.currentlyEditing?.slides;
    if (slides == null || index == null) return null;

    return switch (index) {
      > 0 => slides[index - 1],
      0 => slides.length > 1 ? slides[1] : null,
      _ => null,
    };
  }

  @override
  Future<RemoveSlideFromEditResult> call(
    RemoveSlideFromEditRequest request,
  ) async {
    if (presentationController.currentSlide?.id == request.toRemove.id) {
      return RemoveSlideFromEditResult.beingPresented();
    }

    if (request.toRemove.id == editorController.selected?.id) {
      editorController.selected = _newSelection(request.toRemove);
    }

    editorController.removeSlide(request.toRemove);

    return RemoveSlideFromEditResult.success();
  }
}
