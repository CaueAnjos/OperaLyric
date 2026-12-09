import 'package:operalyric/application/application.dart';
import 'package:mediatr/mediatr.dart';

final class ToggleThemeCommand extends ICommand {}

final class ToggleThemeHandler extends ICommandHandler<ToggleThemeCommand> {
  ToggleThemeHandler({required this.themeManager});

  final IThemeManager themeManager;

  @override
  Future<void> call(ToggleThemeCommand request) async {
    themeManager.toggleBrightness();
  }
}
