import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:operalyric/presentation/presentation.dart';

class PlaylistPage extends StatelessWidget {
  const PlaylistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PlaylistBloc(),
      child: Column(
        children: [
          PlaylistHeader(),
          SizedBox(height: 5),
          Expanded(child: PlaylistView()),
        ],
      ),
    );
  }
}
