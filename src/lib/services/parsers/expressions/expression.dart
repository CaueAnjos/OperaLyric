import 'package:OperaLyric/services/parsers/tokenizer.dart';

class Evaluation<T> {
  Evaluation.error(TokenStream tokens, String message) {
    failureReason = "At [${tokens.lineNumber};${tokens.cursor}]: $message";
  }

  Evaluation.success(this.result);

  T? result;
  late String failureReason;
  bool get successful => result != null;
  bool get failed => result == null;
}

abstract class Expression<T> {
  Future<Evaluation<T>> evaluate(TokenStream tokens);
}
