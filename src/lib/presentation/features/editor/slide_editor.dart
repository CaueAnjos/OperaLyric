import 'package:flutter/material.dart';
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
              slide: Slide(body: 'This is a sample', theme: SlideTheme.paper),
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
      ],
    );
  }
}
