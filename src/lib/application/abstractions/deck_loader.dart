import 'package:operalyric/domain/domain.dart';

abstract interface class IDeckLoader {
  Future<Deck> load(Deck deck);
  String get error;
}
