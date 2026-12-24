import 'explored_area_enums.dart';
import 'explored_areas.dart';

// Contenedor raiz de las 8 areas exploradas de una evaluacion diagnostica. Agrupa cada area
// en un campo tipado para que la UI pueda acceder a sus campos clinicos con autocompletado y
// comprobaciones de tipo en compilacion. Cada area arranca vacia con enabled=false; el
// logopeda las activa segun el caso. Expone un helper byKind() para iteraciones genericas.
class ExploredAreasData {
  final SpeechArea speech;
  final LanguageComprehensionArea languageComprehension;
  final LanguageExpressionArea languageExpression;
  final ReadingWritingArea readingWriting;
  final VoiceArea voice;
  final SwallowingArea swallowing;
  final HearingArea hearing;
  final PragmaticsArea pragmatics;

  const ExploredAreasData({
    this.speech = const SpeechArea(),
    this.languageComprehension = const LanguageComprehensionArea(),
    this.languageExpression = const LanguageExpressionArea(),
    this.readingWriting = const ReadingWritingArea(),
    this.voice = const VoiceArea(),
    this.swallowing = const SwallowingArea(),
    this.hearing = const HearingArea(),
    this.pragmatics = const PragmaticsArea(),
  });

  // Devuelve cuantas areas tiene enabled=true, util para resumenes rapidos y badges.
  int get enabledCount {
    var count = 0;
    if (speech.enabled) count++;
    if (languageComprehension.enabled) count++;
    if (languageExpression.enabled) count++;
    if (readingWriting.enabled) count++;
    if (voice.enabled) count++;
    if (swallowing.enabled) count++;
    if (hearing.enabled) count++;
    if (pragmatics.enabled) count++;
    return count;
  }

  ExploredAreasData copyWith({
    SpeechArea? speech,
    LanguageComprehensionArea? languageComprehension,
    LanguageExpressionArea? languageExpression,
    ReadingWritingArea? readingWriting,
    VoiceArea? voice,
    SwallowingArea? swallowing,
    HearingArea? hearing,
    PragmaticsArea? pragmatics,
  }) {
    return ExploredAreasData(
      speech: speech ?? this.speech,
      languageComprehension:
          languageComprehension ?? this.languageComprehension,
      languageExpression: languageExpression ?? this.languageExpression,
      readingWriting: readingWriting ?? this.readingWriting,
      voice: voice ?? this.voice,
      swallowing: swallowing ?? this.swallowing,
      hearing: hearing ?? this.hearing,
      pragmatics: pragmatics ?? this.pragmatics,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ExploredAreaEnumsMapper.kindCode(ExploredAreaKind.speech): speech.toMap(),
      ExploredAreaEnumsMapper.kindCode(ExploredAreaKind.languageComprehension):
          languageComprehension.toMap(),
      ExploredAreaEnumsMapper.kindCode(ExploredAreaKind.languageExpression):
          languageExpression.toMap(),
      ExploredAreaEnumsMapper.kindCode(ExploredAreaKind.readingWriting):
          readingWriting.toMap(),
      ExploredAreaEnumsMapper.kindCode(ExploredAreaKind.voice): voice.toMap(),
      ExploredAreaEnumsMapper.kindCode(ExploredAreaKind.swallowing): swallowing
          .toMap(),
      ExploredAreaEnumsMapper.kindCode(ExploredAreaKind.hearing): hearing
          .toMap(),
      ExploredAreaEnumsMapper.kindCode(ExploredAreaKind.pragmatics): pragmatics
          .toMap(),
    };
  }

  factory ExploredAreasData.fromMap(Map<String, dynamic> map) {
    Map<String, dynamic> read(ExploredAreaKind kind) {
      final raw = map[ExploredAreaEnumsMapper.kindCode(kind)];
      return raw is Map<String, dynamic> ? raw : const <String, dynamic>{};
    }

    return ExploredAreasData(
      speech: SpeechArea.fromMap(read(ExploredAreaKind.speech)),
      languageComprehension: LanguageComprehensionArea.fromMap(
        read(ExploredAreaKind.languageComprehension),
      ),
      languageExpression: LanguageExpressionArea.fromMap(
        read(ExploredAreaKind.languageExpression),
      ),
      readingWriting: ReadingWritingArea.fromMap(
        read(ExploredAreaKind.readingWriting),
      ),
      voice: VoiceArea.fromMap(read(ExploredAreaKind.voice)),
      swallowing: SwallowingArea.fromMap(read(ExploredAreaKind.swallowing)),
      hearing: HearingArea.fromMap(read(ExploredAreaKind.hearing)),
      pragmatics: PragmaticsArea.fromMap(read(ExploredAreaKind.pragmatics)),
    );
  }
}
