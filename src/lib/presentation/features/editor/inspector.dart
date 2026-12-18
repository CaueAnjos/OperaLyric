import 'package:flutter_bloc/flutter_bloc.dart';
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
  late TextEditingController _themeController;
  late TextEditingController _layoutController;

  void _syncControllers(Slide? toInspect) {
    _titleController = TextEditingController(text: toInspect?.title);
    _bodyController = TextEditingController(text: toInspect?.body);
    _themeController = TextEditingController(text: toInspect?.theme.name);
    _layoutController = TextEditingController(text: toInspect?.layout.name);
  }

  @override
  void initState() {
    super.initState();
    _syncControllers(context.read<EditorBloc>().state?.selected);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _themeController.dispose();

    super.dispose();
  }

  void _updateSlide(BuildContext context, Slide Function(Slide) change) {
    final toInspect = context.read<EditorBloc>().state?.selected;
    if (toInspect == null) return;

    context.read<EditorBloc>().add(
      EditorUpdateSlide(toUpdate: change(toInspect)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<EditorBloc, EditorSession?>(
      listenWhen: (previous, current) =>
          previous?.selected?.id != current?.selected?.id,
      listener: (context, session) => setState(() {
        _syncControllers(session?.selected);
      }),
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
                          _updateSlide(
                            context,
                            (slide) => slide.copyWith(title: title),
                          );
                        },
                        decoration: const InputDecoration(labelText: 'Title'),
                      ),

                      const SizedBox(height: 10),

                      TextField(
                        controller: _bodyController,
                        onChanged: (body) {
                          _updateSlide(
                            context,
                            (slide) => slide.copyWith(body: body),
                          );
                        },
                        decoration: const InputDecoration(labelText: 'Body'),
                        keyboardType: TextInputType.multiline,
                        maxLines: 6,
                      ),

                      const SizedBox(height: 10),

                      DropdownMenu<SlideTheme>(
                        controller: _themeController,
                        onSelected: (theme) {
                          _updateSlide(
                            context,
                            (slide) => slide.copyWith(
                              theme: theme ?? SlideTheme.midnight,
                            ),
                          );
                        },
                        leadingIcon: const Icon(Icons.colorize),
                        label: const Text('Theme'),
                        dropdownMenuEntries: [
                          for (final MapEntry(:key, :value)
                              in SlideTheme.kThemes.entries)
                            DropdownMenuEntry(label: key, value: value),
                        ],
                      ),

                      const SizedBox(height: 10),

                      DropdownMenu<SlideLayout>(
                        controller: _layoutController,
                        onSelected: (layout) {
                          _updateSlide(
                            context,
                            (slide) => slide.copyWith(
                              layout: layout ?? SlideLayout.title,
                            ),
                          );
                        },
                        leadingIcon: const Icon(Icons.layers_outlined),
                        label: const Text('Layout'),
                        dropdownMenuEntries: [
                          for (final MapEntry(:key, :value)
                              in SlideLayout.layouts.entries)
                            DropdownMenuEntry(label: key, value: value),
                        ],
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
