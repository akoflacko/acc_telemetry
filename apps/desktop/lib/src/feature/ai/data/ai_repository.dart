import 'package:acc_desktop/src/feature/ai/data/ai_datasource.dart';
import 'package:acc_desktop/src/rust/api/ai.dart' as rust;
import 'package:acc_shared/acc_shared.dart';

/// AI analysis of a lap.
abstract interface class AiRepository {
  Future<AiPreview> preview(int lapId, {int? referenceId});
  Future<AiResult<AiAnswer>> analyze(int lapId, {int? referenceId, bool refresh = false});
  Future<AiResult<String>> ask(int lapId, String question, {int? referenceId});
}

final class AiRepositoryImpl implements AiRepository {
  AiRepositoryImpl(this._source);

  final AiDataSource _source;

  static AiFailureKind _kind(rust.AiFailureKind k) => switch (k) {
    rust.AiFailureKind.noApiKey => AiFailureKind.noApiKey,
    rust.AiFailureKind.offline => AiFailureKind.offline,
    rust.AiFailureKind.timeout => AiFailureKind.timeout,
    rust.AiFailureKind.rateLimited => AiFailureKind.rateLimited,
    rust.AiFailureKind.unauthorized => AiFailureKind.unauthorized,
    rust.AiFailureKind.invalidResponse => AiFailureKind.invalidResponse,
    rust.AiFailureKind.provider => AiFailureKind.provider,
  };

  static Duration? _retry(BigInt? s) => s == null ? null : Duration(seconds: s.toInt());

  static AiAnswer answer(rust.AiAnswerDto a) => AiAnswer(
    summary: a.summary,
    topLosses: [for (final l in a.topLosses) AiLoss(segment: l.segment, timeLostS: l.timeLostS, reason: l.reason)],
    corners: [for (final c in a.corners) AiAdvice(segment: c.segment, advice: c.advice)],
    fromCache: a.fromCache,
    createdAt: DateTime.tryParse(a.createdAt)?.toLocal() ?? DateTime.now(),
    provider: a.provider,
    model: a.model,
  );

  @override
  Future<AiPreview> preview(int lapId, {int? referenceId}) async {
    final p = await _source.preview(lapId, referenceId);
    return AiPreview(provider: p.provider, model: p.model, system: p.system, user: p.user, cached: p.cached);
  }

  @override
  Future<AiResult<AiAnswer>> analyze(int lapId, {int? referenceId, bool refresh = false}) async =>
      switch (await _source.analyze(lapId, referenceId, refresh: refresh)) {
        rust.AiOutcomeDto_Answer(:final field0) => AiResult.ok(answer(field0)),
        rust.AiOutcomeDto_Failed(:final kind, :final message, :final retryAfterS) => AiResult.failed(
          kind: _kind(kind),
          message: message,
          retryAfter: _retry(retryAfterS),
        ),
      };

  @override
  Future<AiResult<String>> ask(int lapId, String question, {int? referenceId}) async =>
      switch (await _source.ask(lapId, referenceId, question)) {
        rust.AiTextOutcomeDto_Answer(:final field0) => AiResult.ok(field0),
        rust.AiTextOutcomeDto_Failed(:final kind, :final message, :final retryAfterS) => AiResult.failed(
          kind: _kind(kind),
          message: message,
          retryAfter: _retry(retryAfterS),
        ),
      };
}
