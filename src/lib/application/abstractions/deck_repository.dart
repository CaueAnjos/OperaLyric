import 'package:operalyric/domain/domain.dart';

abstract interface class IDeckRepository {
  String get extension;

  Future<Uri?> save(Deck toSave);
  Future<Deck?> loadFromPath(Uri path);
}
