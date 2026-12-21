import 'package:operalyric/domain/domain.dart';

abstract interface class IDeckRepository {
  Future<Uri?> save(Deck toSave);
  Future<Deck?> loadFromPath(Uri path, {String? useThisId});
}
