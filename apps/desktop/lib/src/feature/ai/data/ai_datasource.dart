import 'package:acc_desktop/src/rust/api/ai.dart' as rust;

/// AI requests through the Rust core (the key never reaches Dart).
abstract interface class AiDataSource {
  Future<rust.AiPreviewDto> preview(int lapId, int? referenceId);
  Future<rust.AiOutcomeDto> analyze(int lapId, int? referenceId, {required bool refresh});
  Future<rust.AiTextOutcomeDto> ask(int lapId, int? referenceId, String question);
}

final class FrbAiDataSource implements AiDataSource {
  const FrbAiDataSource();

  @override
  Future<rust.AiPreviewDto> preview(int lapId, int? referenceId) =>
      rust.aiPreview(lapId: lapId, referenceId: referenceId);

  @override
  Future<rust.AiOutcomeDto> analyze(int lapId, int? referenceId, {required bool refresh}) =>
      rust.aiAnalyze(lapId: lapId, referenceId: referenceId, refresh: refresh);

  @override
  Future<rust.AiTextOutcomeDto> ask(int lapId, int? referenceId, String question) =>
      rust.aiAsk(lapId: lapId, referenceId: referenceId, question: question);
}
