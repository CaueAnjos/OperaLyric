import 'package:operalyric/application/application.dart';
import 'package:get_it/get_it.dart';
import 'package:mediatr/mediatr.dart';

export 'toggle_theme.dart';

extension ThemeHandlers on Mediator {
  void registerThemeHandlers(GetIt getIt) {
    registerHandler<ToggleThemeCommand, void, ToggleThemeHandler>(
        () => ToggleThemeHandler(
              themeController: getIt<IThemeController>(),
            ));
  }
}
