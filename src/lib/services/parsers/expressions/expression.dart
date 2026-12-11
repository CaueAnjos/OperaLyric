import 'package:operalyric/services/parsers/tokenizer.dart';

final class Evaluation<T> {
  Evaluation.error(TokenStream tokens, String reason)
      : failureReason = reason,
        failureMessage = "At [${tokens.lineNumber}:${tokens.cursor}]: $reason";

  Evaluation.success(this.result);

  T? result;
  String failureReason = "";
  String failureMessage = "";
  bool get successful => result != null;
  bool get failed => result == null;
}

abstract class Expression<T> {
  Future<Evaluation<T>> evaluate(TokenStream tokens);
}
