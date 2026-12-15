import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/application/application.dart';
import 'package:mediatr/mediatr.dart';

part 'toggle_theme.freezed.dart';

@freezed
final class ToggleThemeCommand with _$ToggleThemeCommand implements ICommand;

final class ToggleThemeHandler({
  required final IThemeController themeController,
}) implements ICommandHandler<ToggleThemeCommand> {
  @override
  Future<void> call(ToggleThemeCommand request) async {
    themeController.toggleBrightness();
  }
}
