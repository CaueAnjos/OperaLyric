import 'package:operalyric/domain/domain.dart';

abstract interface class IDeckPicker {
  Future<List<Deck>> pick();
  Future<Deck?> pickOne();
  Future<Uri?> pickSaveLocation(Deck toSave);
}
