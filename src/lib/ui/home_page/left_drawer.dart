import 'package:OperaLyric/ui/core/clipped_min_width.dart' show ClippedMinWidth;
import 'package:OperaLyric/ui/core/playlist.dart' show Playlist;
import 'package:flutter/material.dart';

class LeftDrawer extends StatelessWidget {
  const LeftDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return ClippedMinWidth(
      minContentWidth: 400,
      child: Container(
        color: ColorScheme.of(context).surfaceContainerLow,
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          children: [
            Expanded(child: Playlist()),
          ],
        ),
      ),
    );
  }
}
