import 'package:material_ui/material_ui.dart';
import 'package:operalyric/presentation/presentation.dart';

final class LyricsLayout extends SlideView {
  const LyricsLayout({required super.slide, super.canEdit, super.key});

  @override
  Widget layout(BuildContext context) {
    return Stack(
      textDirection: TextDirection.ltr,
      children: [
        SlideBackGround(slide: slide),
        Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: LyricView(
              key: ValueKey(slide.id),
              mutate: mutate,
              slide: slide,
            ),
          ),
        ),
      ],
    );
  }
}
