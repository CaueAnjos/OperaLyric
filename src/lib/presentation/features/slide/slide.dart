import 'package:material_ui/material_ui.dart';
import 'package:operalyric/domain/domain.dart';

export 'slide_view.dart';
export 'slide_tile.dart';
export 'design/design.dart';

typedef SlideMutation = Slide Function(Slide);
typedef SlideMutator = void Function(BuildContext, SlideMutation);
