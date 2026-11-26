import 'package:async/async.dart' show StreamQueue;

abstract class Expression<T> {
  Future<T?> evaluate(StreamQueue<String> tokens);
}
