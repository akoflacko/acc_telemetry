import 'package:acc_desktop/src/feature/ai/data/ai_repository.dart';
import 'package:acc_shared/acc_shared.dart';

/// AI analysis. Requests happen only through these calls, which only the
/// "Analyse with AI" button, its "Refresh" and the question field trigger.
final class AiService {
  AiService({required AiRepository ai}) : _ai = ai;

  final AiRepository _ai;

  /// What would be sent; no network.
  Future<AiPreview> preview(int lapId, {int? referenceId}) => _ai.preview(lapId, referenceId: referenceId);

  /// The cached answer if there is one, otherwise a request.
  Future<AiResult<AiAnswer>> analyze(int lapId, {int? referenceId}) => _ai.analyze(lapId, referenceId: referenceId);

  /// Always a new request (replaces the cached answer).
  Future<AiResult<AiAnswer>> refresh(int lapId, {int? referenceId}) =>
      _ai.analyze(lapId, referenceId: referenceId, refresh: true);

  Future<AiResult<String>> ask(int lapId, String question, {int? referenceId}) =>
      _ai.ask(lapId, question.trim(), referenceId: referenceId);
}
