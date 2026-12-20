import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/presentation.dart';

final class DeckView extends StatelessWidget {
  DeckView({super.key});

  final _controller = ScrollController();

  Widget _itemBuilder(BuildContext context, int i, EditorSession session) {
    final slide = session.editing.slides[i];

    return SizedBox(
      key: ValueKey(slide.id),
      width: 400,
      child: SlideTile(
        slide: slide,
        index: i,
        edit: slide.id == session.selected.id,
        onEdit: () =>
            context.read<EditorBloc>().add(EditorSelectSlide(selected: slide)),
        onRemove: () =>
            context.read<EditorBloc>().add(EditorRemoveSlide(toRemove: slide)),
        onAddAfter: () => context.read<EditorBloc>().add(
          EditorAddSlide(at: i + 1, reference: slide),
        ),
        onAddBefore: () => context.read<EditorBloc>().add(
          EditorAddSlide(at: i, reference: slide),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditorBloc, EditorSession?>(
      builder: (context, session) => session != null
          ? Card(
              elevation: 5.0,
              child: Padding(
                padding: EdgeInsetsDirectional.all(10),
                child: Column(
                  children: [
                    SizedBox(
                      height: 50,
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () {
                              context.read<EditorBloc>().add(EditorAddSlide());
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 200,
                      child: Scrollbar(
                        scrollbarOrientation: ScrollbarOrientation.bottom,
                        controller: _controller,
                        child: ReorderableListView.builder(
                          scrollController: _controller,
                          scrollDirection: Axis.horizontal,
                          buildDefaultDragHandles: false,
                          onReorderItem: (from, to) {
                            context.read<EditorBloc>().add(
                              EditorMoveSlide(from: from, to: to),
                            );
                          },
                          itemBuilder: (context, i) =>
                              _itemBuilder(context, i, session),
                          itemCount: session.editing.slides.length,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : const SizedBox(),
    );
  }
}
