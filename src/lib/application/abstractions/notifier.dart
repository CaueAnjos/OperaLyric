import 'package:material_ui/material_ui.dart';

enum NotificationLevel { info, success, error }

abstract interface class INotifier {
  GlobalKey<ScaffoldMessengerState> get snackbarKey;

  Future<void> snack(String message, [NotificationLevel level = .info]);
  Future<void> system(String message);
}
