import 'package:test/test.dart';
import 'package:OperaLyric/domain/entities/id.dart';

void main() {
  group("EntityId", () {
    test("should be unique for 1000 instances", () {
      var ids = List.generate(1000, (int i) => EntityId());
      var idsSet = {...ids};

      bool hasDuplicate = idsSet.length != ids.length;

      expect(hasDuplicate, false);
    });

    test("fromString should be equal to the EntityId", () {
      var id1 = EntityId();
      var id2 = EntityId.fromString(id1.toString());

      expect(id1, id2);
    });
  });
}
