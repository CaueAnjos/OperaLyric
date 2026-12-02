import 'package:flutter_test/flutter_test.dart';
import 'package:OperaLyric/domain/entities/id.dart';

void main() {
  group("EntityId", () {
    test("fromString should be equal to the EntityId", () {
      var id1 = EntityId();
      var id2 = EntityId.fromString(id1.toString());

      expect(id1, equals(id2));
    });

    test("fromString should generate a new id if the string is malformed", () {
      var id = EntityId.fromString("this is not a valid id");

      expect(
          id.toString(),
          allOf(
              isNotNull, isNotEmpty, isNot(equals("this is not a valid id"))));
    });

    test("fromString should generate a new id if the string is null", () {
      var id = EntityId.fromString(null);

      expect(id.toString(), allOf(isNotNull, isNotEmpty, isNot(equals(null))));
    });

    test("toString should be equal to the string used to build the id", () {
      var id = EntityId.fromString("3e0e4b1e-de8f-49f2-bf8f-83ec62bd6997");

      expect(id.toString(), equals("3e0e4b1e-de8f-49f2-bf8f-83ec62bd6997"));
    });
  });
}
