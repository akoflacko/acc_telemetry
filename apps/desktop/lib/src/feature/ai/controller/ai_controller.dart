import 'package:acc_desktop/src/feature/ai/service/ai_service.dart';
import 'package:acc_shared/acc_shared.dart';
import 'package:control/control.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_controller.freezed.dart';

@freezed
abstract class AiViewState with _$AiViewState {
  const factory AiViewState({
    /// The lap and reference the state belongs to.
    int? lapId,
    int? referenceId,

    /// What will be sent; set by [AiController.preview].
    AiPreview? preview,
    AiAnswer? answer,
    AiFailed<AiAnswer>? failure,
    String? questionAnswer,
    AiFailed<String>? questionFailure,
    @Default(false) bool busy,
  }) = _AiViewState;
}

/// "Analyse with AI": preview first, then the request (or the cached answer).
/// Droppable: repeated clicks while a request runs are ignored.
final class AiController extends StateController<AiViewState> with DroppableControllerHandler {
  AiController({required AiService service}) : _service = service, super(initialState: const AiViewState());

  final AiService _service;

  /// Resets the panel for another lap or reference. Synchronous (not a
  /// handled operation), so it never gets dropped by a running request.
  void target(int? lapId, int? referenceId) {
    if (lapId == state.lapId && referenceId == state.referenceId) return;
    setState(AiViewState(lapId: lapId, referenceId: referenceId));
  }

  /// Builds what would be sent (no request).
  void preview() => handle(
    () async {
      final lapId = state.lapId;
      if (lapId == null) return;
      setState(state.copyWith(busy: true));
      setState(state.copyWith(preview: await _service.preview(lapId, referenceId: state.referenceId), busy: false));
    },
    error: (e, _) async => setState(state.copyWith(busy: false, failure: _local('$e'))),
    name: 'preview',
  );

  void dismissPreview() => handle(() async => setState(state.copyWith(preview: null)), name: 'dismissPreview');

  static AiFailed<T> _local<T>(String message) => AiFailed<T>(kind: AiFailureKind.provider, message: message);

  /// Sends the request after the preview was confirmed ([refresh] skips the cache).
  void run({bool refresh = false}) => handle(
    () async {
      final lapId = state.lapId;
      if (lapId == null) return;
      setState(state.copyWith(busy: true, failure: null, preview: null));
      final result = refresh
          ? await _service.refresh(lapId, referenceId: state.referenceId)
          : await _service.analyze(lapId, referenceId: state.referenceId);
      setState(switch (result) {
        AiOk(:final value) => state.copyWith(answer: value, busy: false),
        final AiFailed<AiAnswer> f => state.copyWith(failure: f, busy: false),
      });
    },
    error: (e, _) async => setState(state.copyWith(busy: false, failure: _local('$e'))),
    name: 'run',
  );

  void ask(String question) => handle(
    () async {
      final lapId = state.lapId;
      if (lapId == null || question.trim().isEmpty) return;
      setState(state.copyWith(busy: true, questionFailure: null, questionAnswer: null));
      final result = await _service.ask(lapId, question, referenceId: state.referenceId);
      setState(switch (result) {
        AiOk(:final value) => state.copyWith(questionAnswer: value, busy: false),
        final AiFailed<String> f => state.copyWith(questionFailure: f, busy: false),
      });
    },
    error: (e, _) async => setState(state.copyWith(busy: false, questionFailure: _local('$e'))),
    name: 'ask',
  );
}
