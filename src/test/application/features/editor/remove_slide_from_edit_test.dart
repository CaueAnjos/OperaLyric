import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

void main() {
  group('RemoveSlideFromEditHandler', () {
    late RemoveSlideFromEditHandler handler;
    late RemoveSlideFromEditRequest request;

    const toRemove = Slide(id: '91c1a6fc-894a-4f9c-b785-379979c52d83');
    const deck = Deck(
      id: 'dc5cfa11-ea7b-45a4-b6fe-5499d8086280',
      slides: [toRemove],
    );

    setUp(() {
      handler = RemoveSlideFromEditHandler();

      request = RemoveSlideFromEditRequest(
        EditorSession(editing: deck),
        toRemove: toRemove,
        reference: deck,
      );
    });

    test('should not remove if being presented', () async {
      request = request.copyWith(
        presentationSession: PresentationSession(presenting: deck),
      );

      await expectLater(
        handler.call(request),
        completion(isA<RemoveSlideFromEditBeingPresented>()),
      );
    });

    test('should move selection when removing from midle', () async {
      request = request.copyWith.session(
        selectedIndex: 5,
        editing: Deck(
          id: 'b8804dad-3b89-48c3-8d45-8a2b2e1e9656',
          slides: List.generate(10, (i) => Slide(id: '$i'))
            ..insert(5, toRemove),
        ),
      );

      await expectLater(
        handler.call(request),
        completion(
          isA<RemoveSlideFromEditSuccess>()
              .having(
                (r) => r.session.selectedIndex,
                'selectedIndex',
                equals(4),
              )
              .having((r) => r.session.isDirty, 'isDirty', isTrue),
        ),
      );
    });

    test('should move selection when removing from last', () async {
      request = request.copyWith.session(
        selectedIndex: 9,
        editing: Deck(
          id: 'b8804dad-3b89-48c3-8d45-8a2b2e1e9656',
          slides: List.generate(10, (i) => Slide(id: '$i'))
            ..insert(9, toRemove),
        ),
      );

      await expectLater(
        handler.call(request),
        completion(
          isA<RemoveSlideFromEditSuccess>()
              .having(
                (r) => r.session.selectedIndex,
                'selectedIndex',
                equals(8),
              )
              .having((r) => r.session.isDirty, 'isDirty', isTrue),
        ),
      );
    });

    test('should move selection when removing from first', () async {
      request = request.copyWith.session(
        selectedIndex: 0,
        editing: Deck(
          id: 'b8804dad-3b89-48c3-8d45-8a2b2e1e9656',
          slides: List.generate(10, (i) => Slide(id: '$i'))
            ..insert(0, toRemove),
        ),
      );

      await expectLater(
        handler.call(request),
        completion(
          isA<RemoveSlideFromEditSuccess>()
              .having(
                (r) => r.session.selectedIndex,
                'selectedIndex',
                equals(0),
              )
              .having((r) => r.session.isDirty, 'isDirty', isTrue),
        ),
      );
    });

    test('should not remove if is the last slide', () async {
      request = request.copyWith.session(
        selectedIndex: 0,
        editing: Deck(
          id: 'b8804dad-3b89-48c3-8d45-8a2b2e1e9656',
          slides: [toRemove],
        ),
      );

      await expectLater(
        handler.call(request),
        completion(isA<RemoveSlideFromEditCancelled>()),
      );
    });
  });
}
