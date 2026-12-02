import 'package:OperaLyric/domain/entities/id.dart';
import 'package:OperaLyric/domain/entities/slide.dart';
import 'package:OperaLyric/domain/entities/slide_layout.dart';
import 'package:OperaLyric/domain/entities/slide_theme.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group("Slide", () {
    late Slide slide;
    late EntityId id;

    setUp(() {
      id = EntityId();
      slide = Slide(
          id: id,
          title: "This is a title",
          body: "This is a body",
          layout: SlideLayout.title,
          theme: SlideTheme.moss);
    });

    test("should have the same id as it is given in the constructor", () {
      expect(slide.id, same(id));
    });

    test("fromJson should be equal to its original slide", () {
      var slide2 = Slide.fromJson(slide.toJson());

      expect(slide2.id, equals(slide.id));
      expect(
          slide2,
          isA<Slide>()
              .having((s) => s.layout, "layout", equals(slide2.layout))
              .having((s) => s.theme, "theme", equals(slide2.theme))
              .having((s) => s.title, "title", equals(slide2.title))
              .having((s) => s.body, "body", equals(slide2.body)));
    });

    test("copyWith should create a new Slide", () {
      var slide2 = slide.copyWith();

      expect(slide2.id, isNot(equals(slide.id)),
          reason: "The id must be diferent");
      expect(
          slide2,
          isA<Slide>()
              .having((s) => s.layout, "layout", equals(slide2.layout))
              .having((s) => s.theme, "theme", equals(slide2.theme))
              .having((s) => s.title, "title", equals(slide2.title))
              .having((s) => s.body, "body", equals(slide2.body)));
    });
  });
}
