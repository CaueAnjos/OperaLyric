import 'package:material_ui/material_ui.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/features/slide/bg.dart';

final class SlideView extends StatelessWidget {
  const SlideView({
    required this.slide,
    super.key,
    this.resolution = (1920, 1080),
  });

  final (double, double) resolution;
  final Slide slide;

  Widget _viewFromLayout(SlideLayout layout) {
    return switch (layout.name) {
      'title' => Stack(
        textDirection: TextDirection.ltr,
        children: [
          SlideBackGround(slide: slide),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: 8,
                      decoration: BoxDecoration(
                        color: Color(slide.theme.accent.value),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: slide.title,
                              style: TextStyle(
                                color: Color(slide.theme.fg.value),
                                fontSize: 78,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text: slide.body.isNotEmpty
                                  ? '\n${slide.body}'
                                  : '',
                              style: TextStyle(
                                color: Color(slide.theme.fg.value),
                                fontSize: 40,
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      'lyrics' => Stack(
        textDirection: TextDirection.ltr,
        children: [
          SlideBackGround(slide: slide),
          Center(
            child: Text(
              slide.body.toUpperCase(),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(slide.theme.fg.value),
                fontSize: 64,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),

      _ => Stack(
        textDirection: TextDirection.ltr,
        children: [SlideBackGround(slide: slide)],
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: resolution.$1 / resolution.$2,
      child: FittedBox(
        child: SizedBox(
          width: resolution.$1,
          height: resolution.$2,
          child: _viewFromLayout(slide.layout),
        ),
      ),
    );
  }
}
