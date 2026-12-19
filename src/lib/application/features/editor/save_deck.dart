import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logger/logger.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

part 'save_deck.freezed.dart';

@freezed
final class SaveDeckRequest({
  required final Deck toSave,
  final String? path,
  final bool shouldSelect = false,
}) with _$SaveDeckRequest implements IRequest<SaveDeckResult>;

@freezed
sealed class SaveDeckResult with _$SaveDeckResult {
  const factory SaveDeckResult.success() = SaveDeckSuccess;

  const factory SaveDeckResult.wrongPathFormat(String actualFormat) =
      SaveDeckWrongPathFormat;

  const factory SaveDeckResult.cancelled() = SaveDeckCancelled;
}

final class SaveDeckHandler({
  required final IEditorController editorController,
  required final IDeckPicker deckPicker,
  required final IDeckRepository deckRepository,
  required final INotifier notifier,
  required final Logger logger,
}) implements IRequestHandler<SaveDeckRequest, SaveDeckResult> {
  @override
  Future<SaveDeckResult> call(SaveDeckRequest request) async {
    Uri? toSaveUri = Uri.file(request.toSave.filePath ?? request.path ?? '');

    if (request.shouldSelect || toSaveUri.toFilePath().isEmpty) {
      toSaveUri = await deckPicker.pickSaveLocation(request.toSave);
    }

    if (toSaveUri == null) {
      return SaveDeckResult.cancelled();
    }

    if (!toSaveUri.isScheme('file')) {
      return SaveDeckResult.wrongPathFormat(toSaveUri.scheme);
    }

    try {
      final path = toSaveUri.toFilePath();
      deckRepository.save(request.toSave.copyWith(filePath: path));

      // WARNING: should use `EditorSession` instead
      editorController.notifySaved(path);

      notifier.snack('saved at $path', NotificationLevel.success);
      return SaveDeckResult.success();
    } catch (e) {
      return SaveDeckResult.cancelled();
    }
  }
}
