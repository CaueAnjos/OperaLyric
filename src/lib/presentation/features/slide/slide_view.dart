import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/presentation.dart';

abstract class SlideView extends StatelessWidget {
  const SlideView({
    required this.slide,
    super.key,
    this.canEdit = false,
    this.resolution = (1920, 1080),
  });

  final (double, double) resolution;
  final Slide slide;
  final bool canEdit;

  factory SlideView.fromSlide(Slide slide, {bool canEdit = false}) {
    return switch (slide.layout.name) {
      'lyrics' => LyricsLayout(slide: slide, canEdit: canEdit),
      'normal' => NormalLayout(slide: slide, canEdit: canEdit),
      _ => TitleLayout(slide: slide, canEdit: canEdit),
    };
  }

  Widget layout(BuildContext context);

  SlideMutator? get mutate => canEdit ? _mutate : null;

  void _mutate(BuildContext context, SlideMutation mutation) {
    context.read<EditorBloc>().add(
      EditorUpdateSlide(toUpdate: mutation(slide)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: resolution.$1 / resolution.$2,
      child: FittedBox(
        child: SizedBox(
          width: resolution.$1,
          height: resolution.$2,
          child: layout(context),
        ),
      ),
    );
  }
}
