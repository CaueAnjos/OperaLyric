import 'package:material_ui/material_ui.dart';

final class OperaAppBarView extends StatelessWidget
    implements PreferredSizeWidget {
  const OperaAppBarView({
    super.key,
    this.saved = true,
    this.onPresent,
    this.onToggleTheme,
  });

  final bool saved;
  final VoidCallback? onPresent;
  final VoidCallback? onToggleTheme;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ColorScheme.of(context).surfaceContainerLow,
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(children: [
        const Text('operalyric',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),

        const SizedBox(width: 10),

        IconButton(
          onPressed: onToggleTheme,
          icon: Icon(ColorScheme.of(context).brightness == Brightness.dark
              ? Icons.light_mode
              : Icons.dark_mode),
        ),

        const Spacer(),

        // Save status
        AnimatedOpacity(
          opacity: saved ? 1 : .5,
          duration: const Duration(milliseconds: 200),
          child: Row(children: [
            Icon(saved ? Icons.check : Icons.sync, size: 16),
            const SizedBox(width: 6),
            Text(saved ? 'All changes saved' : 'Saving…',
                style: const TextStyle(fontSize: 12)),
          ]),
        ),

        const SizedBox(width: 20),

        FilledButton.icon(
          onPressed: () {},
          label: Text('Present'),
          icon: Icon(Icons.present_to_all),
        ),
      ]),
    );
  }
}
