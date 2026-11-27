import 'package:OperaLyric/services/parsers/tokenizer.dart';

abstract class Expression<T> {
  Future<T?> evaluate(TokenStream tokens);
}
