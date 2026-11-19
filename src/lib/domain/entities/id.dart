import 'package:uuid/data.dart';
import 'package:uuid/rng.dart';
import 'package:uuid/v4.dart';
import 'package:uuid/uuid.dart';

class EntityId {
  static final uuid = UuidV4(goptions: GlobalOptions(MathRNG()));

  late final String _id;
  EntityId() : _id = uuid.generate();

  EntityId.fromString(String? str) {
    if (str == null) {
      _id = uuid.generate();
      return;
    }

    if (Uuid.isValidUUID(fromString: str)) {
      _id = str;
    }
  }

  @override
  bool operator ==(other) {
    if (other is EntityId && other._id == _id) {
      return true;
    }

    return false;
  }

  @override
  int get hashCode => _id.hashCode;

  @override
  String toString() => _id;
}
