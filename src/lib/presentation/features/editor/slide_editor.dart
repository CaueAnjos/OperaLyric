import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';
import 'package:operalyric/presentation/presentation.dart';
import 'package:operalyric/domain/domain.dart';

final class SlideEditor extends StatelessWidget {
  const SlideEditor({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditorBloc, EditorSession?>(
      buildWhen: (previous, current) =>
          previous?.selected?.id != current?.selected?.id,
      builder: (context, session) => session?.selected != null
          ? Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 1000,
                  child: Card(
                    elevation: 5.0,
                    clipBehavior: Clip.antiAlias,
                    child: BlocSelector<EditorBloc, EditorSession?, Slide?>(
                      selector: (session) => session?.selected,
                      builder: (context, slide) => slide != null
                          ? SlideView(slide: slide)
                          : const SizedBox(),
                    ),
                  ),
                ),
                EditorInspector(),
              ],
            )
          : SizedBox(
              width: 500,
              child: Column(
                children: [
                  Lottie.asset('assets/animations/empty.json'),
                  const Text(
                    'You have no slides selected. Try selecting or creating something.',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 24),
                  ),
                ],
              ),
            ),
    );
  }
}
