import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai.freezed.dart';

/// Exactly what "Analyse with AI" sends.
@freezed
abstract class AiPreview with _$AiPreview {
  const factory AiPreview({
    required String provider,
    required String model,
    required String system,
    required String user,

    /// A cached answer exists: pressing the button shows it without a request.
    required bool cached,
  }) = _AiPreview;
}

@freezed
abstract class AiLoss with _$AiLoss {
  const factory AiLoss({required String segment, required double timeLostS, required String reason}) = _AiLoss;
}

@freezed
abstract class AiAdvice with _$AiAdvice {
  const factory AiAdvice({required String segment, required String advice}) = _AiAdvice;
}

/// The model's analysis.
@freezed
abstract class AiAnswer with _$AiAnswer {
  const factory AiAnswer({
    required String summary,
    required List<AiLoss> topLosses,
    required List<AiAdvice> corners,
    required bool fromCache,
    required DateTime createdAt,
    required String provider,
    required String model,
  }) = _AiAnswer;
}

/// Why a request failed.
enum AiFailureKind { noApiKey, offline, timeout, rateLimited, unauthorized, invalidResponse, provider }

/// Result of an AI request.
@freezed
sealed class AiResult<T> with _$AiResult<T> {
  const factory AiResult.ok(T value) = AiOk<T>;
  const factory AiResult.failed({required AiFailureKind kind, required String message, Duration? retryAfter}) =
      AiFailed<T>;
}

/// The AI provider.
enum AiProvider {
  gemini,

  /// OpenRouter, Groq, Ollama, ... (OpenAI-compatible chat API)
  openAiCompatible;

  String get id => this == gemini ? 'gemini' : 'openai';

  static AiProvider fromId(String id) => id == 'openai' ? openAiCompatible : gemini;
}

/// AI settings (the key itself stays in the OS keyring).
@freezed
abstract class AiSettings with _$AiSettings {
  const factory AiSettings({
    @Default(AiProvider.gemini) AiProvider provider,
    @Default('gemini-2.5-flash') String model,
    @Default('https://generativelanguage.googleapis.com') String baseUrl,
    @Default(false) bool hasKey,
  }) = _AiSettings;
}

/// The reference lap.
@freezed
sealed class ReferenceChoice with _$ReferenceChoice {
  /// Own best lap of the track + car.
  const factory ReferenceChoice.best() = ReferenceBest;
  const factory ReferenceChoice.lap(int lapId) = ReferenceLap;
}

/// Analysis settings.
@freezed
abstract class AnalysisSettings with _$AnalysisSettings {
  const factory AnalysisSettings({
    /// null = the last session's
    String? track,

    /// null = the last session's
    String? carModel,
    @Default(ReferenceChoice.best()) ReferenceChoice reference,
    @Default(26.0) double pressureLow,
    @Default(27.5) double pressureHigh,
    @Default(2000) int gridPoints,
  }) = _AnalysisSettings;
}
