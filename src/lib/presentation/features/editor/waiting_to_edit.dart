import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';
import 'package:operalyric/presentation/presentation.dart';

final class WaitingToEdit extends StatelessWidget {
  const WaitingToEdit({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 400,
      child: Column(
        spacing: 10,
        children: [
          Lottie.asset('assets/animations/without_work_to_do.json'),
          const Text(
            'I am waiting to edit something',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 24),
          ),
          Row(
            spacing: 20,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  context.read<EditorBloc>().add(EditorOpenDeck());
                },
                label: const Text('Open'),
                icon: const Icon(Icons.upload),
              ),
              FilledButton.icon(
                onPressed: () {
                  context.read<EditorBloc>().add(EditorCreateNewDeck());
                },
                label: const Text('New'),
                icon: const Icon(Icons.create),
              ),
            ],
          ),
          const Text(
            'You can also select any deck on playlist to edit!',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w300),
          ),
        ],
      ),
    );
  }
}
