import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/presentation.dart';
import 'package:popover/popover.dart';

final class EditorInspector extends StatelessWidget {
  const EditorInspector({super.key});

  Future<void> _saveLongPressed(BuildContext context) async {
    final bloc = context.read<EditorBloc>();
    final session = bloc.state;
    final editing = bloc.state?.editing;
    if (session == null || editing == null) return;

    await showPopover(
      width: 160,
      height: 220,
      context: context,
      bodyBuilder: (context) => Material(
        type: MaterialType.transparency,
        child: Column(
          children: [
            ListTile(
              title: Text('Save'),
              onTap: () {
                bloc.add(EditorSaveChanges());
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('Save As'),
              onTap: () {
                bloc.add(EditorSaveChanges(shouldSelect: true));
                Navigator.pop(context);
              },
            ),
            const Divider(),
            ListTile(
              textColor: ColorScheme.of(context).tertiary,
              title: Text('Open'),
              onTap: () {
                bloc.add(EditorOpenDeck());
                Navigator.pop(context);
              },
            ),
            ListTile(
              textColor: ColorScheme.of(context).error,
              title: Text('Close'),
              onLongPress: () async {
                if (session.isDirty) {
                  await showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Unsaved Changes'),
                      content: const Text(
                        'Closing without saving will cause you to lose your progress. Is this what you want to do?',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            bloc.add(EditorCloseSession(force: true));
                            Navigator.pop(context);
                          },
                          child: const Text('Close anyway'),
                        ),
                        FilledButton(
                          onPressed: () {
                            bloc.add(EditorSaveChanges());
                            bloc.add(EditorCloseSession());
                            Navigator.pop(context);
                          },
                          child: const Text('Save and Close'),
                        ),
                      ],
                    ),
                  );
                }

                bloc.add(EditorCloseSession());
                if (context.mounted) {
                  Navigator.pop(context);
                }
              },

              onTap: () {
                bloc.add(EditorCloseSession());
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _savePressed(BuildContext context) async {
    final bloc = context.read<EditorBloc>();
    final editing = bloc.state?.editing;
    if (editing == null) return;

    bloc.add(EditorSaveChanges());
  }

  Future<void> _titlePressed(BuildContext context) async {
    final bloc = context.read<EditorBloc>();
    final slide = bloc.state?.selected;
    if (slide == null) return;

    final controller = TextEditingController(text: slide.title);

    await showPopover(
      width: 300,
      context: context,
      bodyBuilder: (context) => Material(
        type: MaterialType.transparency,
        child: TextField(
          autofocus: true,
          controller: controller,
          maxLength: 128,
          onChanged: (title) => bloc.add(
            EditorUpdateSlide(toUpdate: slide.copyWith(title: title)),
          ),
          onSubmitted: (_) => Navigator.pop(context),
        ),
      ),
    );
  }

  Future<void> _bodyPressed(BuildContext context) async {
    final bloc = context.read<EditorBloc>();
    final slide = bloc.state?.selected;
    if (slide == null) return;

    final controller = TextEditingController(text: slide.body);

    await showPopover(
      width: 300,
      context: context,
      bodyBuilder: (context) => Material(
        type: MaterialType.transparency,
        child: TextField(
          minLines: 1,
          maxLines: 6,
          autofocus: true,
          controller: controller,
          maxLength: 512,
          onChanged: (body) =>
              bloc.add(EditorUpdateSlide(toUpdate: slide.copyWith(body: body))),
          onSubmitted: (_) => Navigator.pop(context),
        ),
      ),
    );
  }

  Future<void> _layoutPressed(BuildContext context) async {
    final bloc = context.read<EditorBloc>();
    final slide = bloc.state?.selected;
    if (slide == null) return;

    final controller = TextEditingController(text: slide.layout.name);

    await showPopover(
      context: context,
      bodyBuilder: (context) => Material(
        type: MaterialType.transparency,
        child: DropdownMenu<SlideLayout>(
          controller: controller,
          onSelected: (layout) => bloc.add(
            EditorUpdateSlide(
              toUpdate: slide.copyWith(layout: layout ?? slide.layout),
            ),
          ),
          dropdownMenuEntries: [
            for (final MapEntry(:key, :value) in SlideLayout.layouts.entries)
              DropdownMenuEntry(value: value, label: key),
          ],
        ),
      ),
    );
  }

  Future<void> _themePressed(BuildContext context) async {
    final bloc = context.read<EditorBloc>();
    final slide = bloc.state?.selected;
    if (slide == null) return;

    final controller = TextEditingController(text: slide.theme.name);

    await showPopover(
      context: context,
      bodyBuilder: (context) => Material(
        type: MaterialType.transparency,
        child: DropdownMenu<SlideTheme>(
          controller: controller,
          onSelected: (theme) => bloc.add(
            EditorUpdateSlide(
              toUpdate: slide.copyWith(theme: theme ?? slide.theme),
            ),
          ),
          dropdownMenuEntries: [
            for (final MapEntry(:key, :value) in SlideTheme.kThemes.entries)
              DropdownMenuEntry(value: value, label: key),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: ColorScheme.of(context).surfaceContainerHigh,
        borderRadius: BorderRadiusGeometry.circular(10),
        border: BoxBorder.all(color: ColorScheme.of(context).tertiary),
        boxShadow: [
          BoxShadow(
            color: ColorScheme.of(context).tertiary,
            spreadRadius: -0.5,
            blurRadius: 5,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Builder(
              builder: (context) => IconButton(
                tooltip: 'Title',
                onPressed: () async => await _titlePressed(context),
                icon: const Icon(Icons.title, size: 16),
              ),
            ),
            Builder(
              builder: (context) => IconButton(
                tooltip: 'Body',
                onPressed: () async => await _bodyPressed(context),
                icon: const Icon(Icons.subtitles, size: 16),
              ),
            ),
            Builder(
              builder: (context) => IconButton(
                tooltip: 'Layout',
                onPressed: () async => await _layoutPressed(context),
                icon: const Icon(Icons.layers, size: 16),
              ),
            ),
            Builder(
              builder: (context) => IconButton(
                tooltip: 'Theme',
                onPressed: () async => await _themePressed(context),
                icon: const Icon(Icons.format_paint, size: 16),
              ),
            ),

            const VerticalDivider(),

            const Spacer(),

            const VerticalDivider(),
            BlocSelector<EditorBloc, EditorSession?, bool>(
              selector: (session) => session?.autoSave == true,
              builder: (context, autoSave) => Switch(
                value: autoSave,
                onChanged: (active) =>
                    context.read<EditorBloc>().add(EditorSetAutoSave(active)),
              ),
            ),
            BlocBuilder<EditorBloc, EditorSession?>(
              buildWhen: (previous, current) =>
                  previous?.editing.name != current?.editing.name ||
                  previous?.isDirty != current?.isDirty,
              builder: (context, session) => session != null
                  ? Row(
                      children: [
                        Badge(
                          isLabelVisible: session.isDirty,
                          smallSize: 8,
                          backgroundColor: Theme.of(context).colorScheme.error,
                          alignment: AlignmentDirectional.topEnd,
                          child: GestureDetector(
                            onSecondaryTap: () async =>
                                await _saveLongPressed(context),
                            child: TextButton(
                              onPressed: () async =>
                                  await _savePressed(context),
                              onLongPress: () async =>
                                  await _saveLongPressed(context),
                              child: Text(session.editing.name),
                            ),
                          ),
                        ),
                      ],
                    )
                  : const SizedBox(),
            ),
          ],
        ),
      ),
    );
  }
}
