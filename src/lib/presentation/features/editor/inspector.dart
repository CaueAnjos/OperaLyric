import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/web.dart';
import 'package:material_ui/material_ui.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/presentation.dart';

final class EditorInspector extends StatefulWidget {
  const EditorInspector({super.key});

  @override
  State<EditorInspector> createState() => _EditorInspectorState();
}

class _EditorInspectorState extends State<EditorInspector> {
  late TextEditingController _titleController;
  late TextEditingController _bodyController;
  late Slide? selected;

  void _resetFields(Slide? slide) {
    _titleController = TextEditingController(text: slide?.title ?? '');
    _bodyController = TextEditingController(text: slide?.body ?? '');
    selected = slide;
  }

  @override
  void initState() {
    super.initState();

    _resetFields(null);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<EditorBloc, EditorSession?>(
      listenWhen: (previous, current) {
        return previous?.selected?.id != current?.selected?.id;
      },
      listener: (context, session) =>
          setState(() => _resetFields(session?.selected)),
      child: Card(
        elevation: 5,
        child: SizedBox(
          width: 400,
          height: 600,
          child: Padding(
            padding: EdgeInsetsDirectional.all(10),
            child: Column(
              children: [
                Row(
                  spacing: 10,
                  children: [
                    const Icon(Icons.edit),
                    const Text(
                      'Inspector',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const Divider(),
                Expanded(
                  child: ListView(
                    children: [
                      TextField(
                        controller: _titleController,
                        onChanged: (title) {
                          final s = selected;
                          if (s == null) return;

                          context.read<EditorBloc>().add(
                            EditorUpdateSlide(
                              toUpdate: s.copyWith(title: title),
                            ),
                          );
                        },
                        decoration: const InputDecoration(labelText: 'Title'),
                      ),
                      TextField(
                        controller: _bodyController,
                        onChanged: (body) {
                          final s = selected;
                          if (s == null) return;

                          context.read<EditorBloc>().add(
                            EditorUpdateSlide(toUpdate: s.copyWith(body: body)),
                          );
                        },
                        decoration: const InputDecoration(labelText: 'Body'),
                        keyboardType: TextInputType.multiline,
                        maxLines: 6,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
