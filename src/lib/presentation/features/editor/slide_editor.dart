import 'package:material_ui/material_ui.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/presentation.dart';

final class SlideEditor extends StatelessWidget {
  const SlideEditor({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 1000,
          child: Card(
            elevation: 5.0,
            clipBehavior: Clip.antiAlias,
            child: SlideView(
              slide: const Slide(
                id: 'a369d130-42f8-41ea-845b-e19233623523',
                title: 'title',
                body: 'This is a sample',
                theme: SlideTheme.paper,
                layout: SlideLayout.title,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
