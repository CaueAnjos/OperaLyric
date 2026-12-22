import 'package:material_ui/material_ui.dart';
import 'package:operalyric/presentation/presentation.dart';

final class NormalLayout extends SlideView {
  const NormalLayout({required super.slide, super.canEdit, super.key});

  @override
  Widget layout(BuildContext context) {
    return Stack(
      textDirection: TextDirection.ltr,
      children: [
        SlideBackGround(slide: slide),
        Positioned(
          child: TitleView(
            key: ValueKey(slide.id),
            mutate: mutate,
            slide: slide,
          ),
        ),
        Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: BodyView(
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
