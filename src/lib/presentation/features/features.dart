import 'package:get_it/get_it.dart';
import 'package:operalyric/presentation/presentation.dart';

export 'app.dart';
export 'app_bar/app_bar.dart';
export 'editor/editor.dart';
export 'home.dart';
export 'left_drawer.dart';
export 'main.dart';
export 'playlist/playlist.dart';
export 'slide/slide.dart';

extension FeaturesBlocs on GetIt {
  void registerFeaturesBlocs() {
    registerPlaylistBlocs();
    registerEditorBlocs();
  }
}
