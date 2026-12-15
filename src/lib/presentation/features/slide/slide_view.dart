import 'package:material_ui/material_ui.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/features/slide/bg.dart';

// TODO: this should adapt to layouts
final class SlideView extends StatelessWidget {
  const SlideView({
    required this.slide,
    super.key,
    this.resolution = (1920, 1080),
  });

  final (double, double) resolution;
  final Slide slide;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: resolution.$1 / resolution.$2,
      child: FittedBox(
        child: SizedBox(
          width: resolution.$1,
          height: resolution.$2,
          child: Stack(
            textDirection: TextDirection.ltr,
            children: [
              SlideBackGround(slide: slide),
              Center(
                child: Text(
                  slide.body,
                  style: TextStyle(
                    color: Color(slide.theme.fg.value),
                    fontSize: 64,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
