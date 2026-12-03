import 'package:OperaLyric/domain/entities/deck.dart';
import 'package:OperaLyric/services/notifiers/playlist_notifier.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import 'playlist_tile.dart' show PlaylistTile;

class Playlist extends StatefulWidget {
  const Playlist({super.key});

  @override
  State<StatefulWidget> createState() => _PlaylistState();
}

class _PlaylistState extends State<Playlist> {
  final _playlistNotifier = PlaylistNotifier();

  Widget _buildListView() => _playlistNotifier.paths.isNotEmpty
      ? ReorderableListView.builder(
          buildDefaultDragHandles: false,
          footer: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                TextButton(
                  onPressed: () {
                    _playlistNotifier.clear();
                  },
                  child: Text("Clear"),
                ),
                Spacer(),
              ],
            ),
          ),
          onReorderItem: (from, to) {
            _playlistNotifier.move(from, to);
          },
          itemCount: _playlistNotifier.paths.length,
          itemBuilder: (ctx, i) {
            final path = _playlistNotifier.paths[i];

            return PlaylistTile(
              index: i,
              key: ValueKey(path.$1),
              title: Deck.nameFromPath(path.$2),
              subtitle: path.$2,
              present: path.$1 == _playlistNotifier.present,
              edit: path.$1 == _playlistNotifier.edit,
              onPresent: () {
                _playlistNotifier.selectForPresent(path.$1);
              },
              onEdit: () {
                _playlistNotifier.selectForEdit(path.$1);
              },
              onRemove: () {
                _playlistNotifier.remove(path.$1);
              },
            );
          },
        )
      : Center(
          child: Text("Empty"),
        );

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _playlistNotifier,
      builder: (ctx, child) => Column(
        children: [
          Row(
            children: [
              Text(
                "PLAYLIST",
                style: TextStyle(fontWeight: FontWeight.w200),
                overflow: TextOverflow.fade,
                maxLines: 1,
              ),
              Container(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorScheme.of(context).secondary,
                ),
                child: Text(
                  _playlistNotifier.paths.length.toString(),
                  style: TextStyle(color: ColorScheme.of(context).onSecondary),
                ),
              ),
              Spacer(),
              TextButton(
                onPressed: () async {
                  final files = await FilePicker.pickFiles(
                    dialogTitle: "Select decks to add to playlist",
                    type: FileType.custom,
                    allowedExtensions: const ["md"],
                  );
                  final paths = files
                      .where((f) => f.path != null)
                      .map((f) => f.path as String);

                  _playlistNotifier.add(paths);
                },
                child: Text("+"),
              )
            ],
          ),
          SizedBox(height: 5),
          Expanded(child: _buildListView()),
        ],
      ),
    );
  }
}
