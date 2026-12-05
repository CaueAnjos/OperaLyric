import 'package:OperaLyric/application/application.dart';
import 'package:get_it/get_it.dart';
import 'package:mediatr/mediatr.dart';

export 'playlist/playlist.dart';

extension FeaturesHandlers on Mediator {
  void registerFeaturesHandlers(GetIt getIt) {
    registerPlaylistHandlers(getIt);
  }
}
