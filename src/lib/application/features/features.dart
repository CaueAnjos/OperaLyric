import 'package:operalyric/application/application.dart';
import 'package:get_it/get_it.dart';
import 'package:mediatr/mediatr.dart';

export 'editor/editor.dart';
export 'playlist/playlist.dart';
export 'theme/theme.dart';

extension FeaturesHandlers on Mediator {
  void registerFeaturesHandlers(GetIt getIt) {
    registerEditorHandlers(getIt);
    registerPlaylistHandlers(getIt);
    registerThemeHandlers(getIt);
  }
}
