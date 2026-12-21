import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logger/logger.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

part 'save_deck.freezed.dart';

@freezed
final class SaveDeckRequest(
  final EditorSession session, {
  final String? path,
  final bool shouldSelect = false,
  final bool quiet = false,
}) with _$SaveDeckRequest implements IRequest<SaveDeckResult>;

@freezed
sealed class SaveDeckResult with _$SaveDeckResult {
  const factory SaveDeckResult.success(EditorSession session) = SaveDeckSuccess;

  const factory SaveDeckResult.wrongPathFormat(String actualFormat) =
      SaveDeckWrongPathFormat;

  const factory SaveDeckResult.cancelled() = SaveDeckCancelled;

  const factory SaveDeckResult.couldNotSave() = SaveDeckCouldNotSave;
}

final class SaveDeckHandler({
  required final IDeckPicker deckPicker,
  required final IDeckRepository deckRepository,
  final Logger? logger,
  final INotifier? notifier,
}) implements IRequestHandler<SaveDeckRequest, SaveDeckResult> {
  @override
  Future<SaveDeckResult> call(SaveDeckRequest request) async {
    final notify = request.quiet ? null : notifier;

    final toSave = request.session.editing;
    Uri? toSaveUri = Uri.file(toSave.filePath ?? request.path ?? '');

    if (request.shouldSelect || toSaveUri.toFilePath().isEmpty) {
      toSaveUri = await deckPicker.pickSaveLocation(toSave);
    }

    if (toSaveUri == null) {
      return SaveDeckResult.cancelled();
    }

    if (!toSaveUri.isScheme('file')) {
      return SaveDeckResult.wrongPathFormat(toSaveUri.scheme);
    }

    try {
      final path = toSaveUri.toFilePath();
      final savedOnPathUri = await deckRepository.save(
        toSave.copyWith(filePath: path),
      );

      final saved = toSave.copyWith(filePath: savedOnPathUri!.toFilePath());

      notify?.snack('saved at $path', NotificationLevel.success);
      return SaveDeckResult.success(
        request.session.copyWith(editing: saved, reference: saved),
      );
    } catch (e) {
      notify?.snack(
        'Sorry, but I could not save. Try changing save path.',
        NotificationLevel.error,
      );

      logger?.e(
        '[SaveDeckHandler]: could not save file with this exception:'
        '$e',
      );
      return SaveDeckResult.couldNotSave();
    }
  }
}
