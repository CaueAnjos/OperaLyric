import 'package:material_ui/material_ui.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/presentation.dart';

final class LyricView extends StatefulWidget {
  const LyricView({required this.mutate, required this.slide, super.key});

  final Slide slide;
  final SlideMutator? mutate;

  @override
  State<LyricView> createState() => _LyricViewState();
}

class _LyricViewState extends State<LyricView> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.slide.body);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      color: Color(widget.slide.theme.fg.value),
      fontSize: 78,
      fontWeight: FontWeight.bold,
    );

    return Center(
      child: widget.mutate != null
          ? TextField(
              decoration: const InputDecoration.collapsed(hintText: 'Body'),
              maxLines: null,
              controller: _controller,
              onChanged: (body) => widget.mutate?.call(
                context,
                (slide) => slide.copyWith(body: body),
              ),
              style: style,
              textAlign: TextAlign.center,
            )
          : Text(widget.slide.body, style: style, textAlign: TextAlign.center),
    );
  }
}
