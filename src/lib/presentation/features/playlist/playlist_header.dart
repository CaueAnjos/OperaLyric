import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/presentation/presentation.dart';

final class PlaylistHeader extends StatelessWidget {
  const PlaylistHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlaylistBloc, Playlist>(
      builder: (context, playlist) => Row(
        children: [
          Text(
            'PLAYLIST',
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
              playlist.list.length.toString(),
              style: TextStyle(color: ColorScheme.of(context).onSecondary),
            ),
          ),
          Spacer(),
          TextButton(
            onPressed: () async {
              context.read<PlaylistBloc>().add(PlaylistImport());
            },
            child: Text('+'),
          ),
        ],
      ),
    );
  }
}
