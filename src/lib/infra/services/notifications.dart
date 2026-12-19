import 'package:material_ui/material_ui.dart';
import 'package:operalyric/application/application.dart';

final class Notifications implements INotifier {
  @override
  final snackbarKey = GlobalKey<ScaffoldMessengerState>();

  @override
  Future<void> snack(String message, [NotificationLevel level = .info]) async {
    final context = snackbarKey.currentContext;
    if (context == null) return;

    snackbarKey.currentState
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          showCloseIcon: true,
          elevation: 5,
          width: 700,
          content: switch (level) {
            NotificationLevel.success => Row(
              children: [
                Icon(Icons.check, color: ColorScheme.of(context).onPrimary),
                const SizedBox(width: 10),
                Center(
                  child: Text(
                    message,
                    style: TextStyle(color: ColorScheme.of(context).onPrimary),
                  ),
                ),
              ],
            ),

            NotificationLevel.error => Row(
              children: [
                Icon(Icons.error, color: ColorScheme.of(context).onError),
                const SizedBox(width: 10),
                Center(
                  child: Text(
                    message,
                    style: TextStyle(color: ColorScheme.of(context).onError),
                  ),
                ),
              ],
            ),

            NotificationLevel.info => Row(
              children: [
                Icon(Icons.info, color: ColorScheme.of(context).onTertiary),
                const SizedBox(width: 10),
                Center(
                  child: Text(
                    message,
                    style: TextStyle(color: ColorScheme.of(context).onTertiary),
                  ),
                ),
              ],
            ),
          },

          backgroundColor: switch (level) {
            NotificationLevel.success => ColorScheme.of(context).primary,
            NotificationLevel.error => ColorScheme.of(context).error,
            NotificationLevel.info => ColorScheme.of(context).tertiary,
          },
        ),
      );
  }

  @override
  Future<void> system(String message) {
    // TODO: implement system
    throw UnimplementedError();
  }
}
