import 'package:operalyric/domain/entities/id.dart';

abstract class Entity {
  EntityId get id;

  const Entity();

  @override
  operator ==(other) {
    if (other is Entity) {
      return id == other.id;
    } else {
      return false;
    }
  }

  @override
  int get hashCode => id.hashCode;
}
