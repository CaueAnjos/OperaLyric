import 'package:flutter/material.dart';

import 'desktop.dart';
import 'displays.dart';
import 'model.dart';
import 'present.dart';
import 'presenter.dart';
import 'settings.dart';

/// Opens a presentation in the mode the user picked. [slides] must already
/// have repeat sections resolved (see [resolveAll]).
///
/// In automatic mode the presenter view and a separate output window are used
/// whenever two or more monitors are connected, with the output window going
/// fullscreen on the other monitor.
Future<void> startPresentation(
  BuildContext context, {
  required AppSettings settings,
  required List<Slide> slides,
  List<String>? sources,
  int start = 0,
}) async {
  final navigator = Navigator.of(context);

  var dual = false;
  String? outputDisplay;
  if (isDesktop && settings.presentMode != PresentMode.single) {
    final displays = await listDisplays();
    dual = settings.presentMode == PresentMode.dual || displays.length >= 2;
    // With a single monitor the output stays a normal window you can place.
    outputDisplay = (await pickOutputDisplay(displays))?.id;
  }

  final route = dual
      ? MaterialPageRoute<void>(
          builder: (_) => PresenterPage(
            slides: slides,
            sources: sources,
            start: start,
            outputDisplayId: outputDisplay,
            outputFullscreen: outputDisplay != null,
          ),
        )
      : presentRoute(slides: slides, sources: sources, start: start);
  await navigator.push(route);
}

/// "Present" button with a small menu to pick the presentation mode.
class PresentButton extends StatelessWidget {
  const PresentButton({super.key, required this.settings, required this.onPressed});

  final AppSettings settings;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        final mode = settings.presentMode;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton.icon(
              onPressed: onPressed,
              icon: Icon(mode == PresentMode.dual ? Icons.cast_rounded : Icons.play_arrow_rounded),
              label: Text(mode == PresentMode.dual ? 'Present (2 windows)' : 'Present'),
            ),
            if (isDesktop)
              PopupMenuButton<PresentMode>(
                tooltip: 'Presentation mode',
                icon: const Icon(Icons.arrow_drop_down_rounded),
                onSelected: (m) => settings.update(presentMode: m),
                itemBuilder: (_) => [
                  CheckedPopupMenuItem(
                    value: PresentMode.auto,
                    checked: mode == PresentMode.auto,
                    child: const Text('Automatic (presenter view with 2+ monitors)'),
                  ),
                  CheckedPopupMenuItem(
                    value: PresentMode.single,
                    checked: mode == PresentMode.single,
                    child: const Text('Fullscreen on this screen'),
                  ),
                  CheckedPopupMenuItem(
                    value: PresentMode.dual,
                    checked: mode == PresentMode.dual,
                    child: const Text('Presenter view + output window'),
                  ),
                ],
              ),
          ],
        );
      },
    );
  }
}
