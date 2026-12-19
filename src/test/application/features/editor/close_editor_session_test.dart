import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

final class MockEditorController extends Mock implements IEditorController;

final class MockNotifier extends Mock implements INotifier;

void main() {
  group('CloseEditorSessionHandler', () {
    late MockEditorController mockEditorController;
    late CloseEditorSessionHandler handler;
    late CloseEditorSessionRequest request;
    late MockNotifier mockNotifier;

    setUp(() {
      registerFallbackValue(NotificationLevel.info);

      mockNotifier = MockNotifier();
      when(() => mockNotifier.snack(any(), any()))
          .thenAnswer((_) => Future.value());

      mockEditorController = MockEditorController();

      handler = CloseEditorSessionHandler(
        editorController: mockEditorController,
        notifier: mockNotifier,
      );
      request = CloseEditorSessionRequest();
    });

    test('should close if do not have unsaved changes', () async {
      when(() => mockEditorController.haveUnsavedChanges).thenReturn(false);

      await expectLater(
        handler.call(request),
        completion(isA<CloseEditorSessionSuccess>()),
      );

      verify(() => mockEditorController.currentlyEditing = null);
    });

    test('should close if force', () async {
      when(() => mockEditorController.haveUnsavedChanges).thenReturn(true);
      request = request.copyWith(force: true);

      await expectLater(
        handler.call(request),
        completion(isA<CloseEditorSessionSuccess>()),
      );

      verify(() => mockEditorController.currentlyEditing = null);
    });

    test('should not close session if have unsaved changes', () async {
      final editing = const Deck(id: 'f6ea5803-5e93-45b2-b700-8665ffde736d');

      when(() => mockEditorController.currentlyEditing).thenReturn(editing);
      when(() => mockEditorController.haveUnsavedChanges).thenReturn(true);

      await expectLater(
        handler.call(request),
        completion(
          isA<CloseEditorSessionUnsavedChanges>().having(
            (r) => r.editing,
            'editing Deck',
            same(editing),
          ),
        ),
      );

      verifyNever(() => mockEditorController.currentlyEditing = any());
    });
  });
}
