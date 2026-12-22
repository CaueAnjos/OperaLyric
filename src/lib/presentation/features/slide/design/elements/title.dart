import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/presentation.dart';

final class TitleView extends StatefulWidget {
  const TitleView({required this.mutate, required this.slide, super.key});

  final Slide slide;
  final SlideMutator? mutate;

  @override
  State<TitleView> createState() => _TitleViewState();
}

class _TitleViewState extends State<TitleView> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.slide.title);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final titleStyle = TextStyle(
      color: Color(widget.slide.theme.fg.value),
      fontSize: 78,
      fontWeight: FontWeight.bold,
    );

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: 8,
            decoration: BoxDecoration(
              color: Color(widget.slide.theme.accent.value),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: widget.mutate != null
                ? Material(
                    type: MaterialType.transparency,
                    child: TextField(
                      key: widget.key,
                      controller: _controller,
                      onChanged: (title) => widget.mutate?.call(
                        context,
                        (slide) => slide.copyWith(title: title),
                      ),
                      maxLines: null,
                      textAlign: TextAlign.left,
                      style: titleStyle,
                      decoration: const InputDecoration.collapsed(
                        hintText: 'Title',
                      ),
                    ),
                  )
                : Text(widget.slide.title, style: titleStyle),
          ),
        ],
      ),
    );
  }
}
