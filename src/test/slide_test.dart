import 'package:OperaLyric/domain/entities/id.dart';
import 'package:OperaLyric/domain/entities/slide.dart';
import 'package:test/test.dart';

void main() {
  group("Slide", () {
    test("should have the same id as it is given in the constructor", () {
      var id = EntityId();
      var slide = Slide(id: id);

      expect(slide.id, id);
    });

    test("fromJson should be equal to its original slide", () {
      var slide1 = Slide(title: "Hello", body: "This is my body");
      var slide2 = Slide.fromJson(slide1.toJson());

      expect(slide1.id, slide2.id);
      expect(slide1.layout, slide2.layout);
      expect(slide1.theme, slide2.theme);
      expect(slide1.title, slide2.title);
      expect(slide1.body, slide2.body);
      expect(slide1.label, slide2.label);
    });

    test("copyWith should create a new Slide with changes", () {
      var slide = Slide(title: "Hello", body: "This is my body");
      var slideWith = slide.copyWith(id: EntityId(), title: "Ola");

      expect(slideWith.body, slide.body);
      expect(slideWith.title, "Ola");
    });
  });
}
