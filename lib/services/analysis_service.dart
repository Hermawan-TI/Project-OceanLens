import '../models/analysis_model.dart';
import '../models/topic_model.dart';
import 'service.dart';
import 'topic_service.dart';

class AnalysisService {
  static const int _maxOverallTexts = 80;
  static const int _maxTextsPerSource = 30;
  static const int _maxSources = 5;

  static Future<AnalysisSummary> getSummary() async {
    final topics = await TopicService.getTopics();
    final articles = topics.expand((topic) => topic.articles).toList();
    final titles = articles
        .map((article) => article.title.trim())
        .where((title) => title.isNotEmpty)
        .toList();

    final sourceNames = articles
        .map((article) => article.source.trim().toLowerCase())
        .where((source) => source.isNotEmpty)
        .toSet();

    final overallFuture = _analyzeTexts(titles.take(_maxOverallTexts).toList());
    final sourceFuture = _analyzeBySource(articles);

    return AnalysisSummary(
      totalTopics: topics.length,
      totalArticles: topics.fold(0, (total, topic) => total + topic.articleCount),
      totalSources: sourceNames.length,
      analyzedTexts: titles.length,
      overallSentiment: await overallFuture,
      sourceSentiments: await sourceFuture,
      topTopics: topics.take(5).toList(),
    );
  }

  static Future<List<SourceSentimentSummary>> _analyzeBySource(
      List<TopicArticle> articles,
      ) async {
    final grouped = <String, List<String>>{};
    final displayNames = <String, String>{};

    for (final article in articles) {
      final sourceKey = article.source.trim().toLowerCase();
      final title = article.title.trim();

      if (sourceKey.isEmpty || title.isEmpty) continue;

      displayNames.putIfAbsent(sourceKey, () => _capitalize(article.source.trim()));
      grouped.putIfAbsent(sourceKey, () => []).add(title);
    }

    final entries = grouped.entries.toList()
      ..sort((a, b) => b.value.length.compareTo(a.value.length));

    final topEntries = entries.take(_maxSources).toList();
    final results = await Future.wait(
      topEntries.map((entry) async {
        final sentiment = await _analyzeTexts(
          entry.value.take(_maxTextsPerSource).toList(),
        );

        return SourceSentimentSummary(
          source: displayNames[entry.key] ?? entry.key,
          articleCount: entry.value.length,
          sentiment: sentiment,
        );
      }),
    );

    return results;
  }

  static Future<SentimentSummary?> _analyzeTexts(List<String> texts) async {
    if (texts.isEmpty) return null;

    try {
      final response = await ApiService.analyzeSentiment(texts);
      return _parseSentiment(response);
    } catch (e) {
      return null;
    }
  }

  static SentimentSummary? _parseSentiment(Map<String, dynamic> response) {
    final dataWrapper = response['data'];
    if (dataWrapper is! Map) return null;

    final data = dataWrapper['data'];
    if (data is! Map) return null;

    final distribution = data['distribution'];
    if (distribution is! Map) return null;

    return SentimentSummary(
      sentiment: data['sentiment']?.toString() ?? 'TIDAK DIKETAHUI',
      positive: _percentageToRatio(distribution['positive']),
      negative: _percentageToRatio(distribution['negative']),
    );
  }

  static double _percentageToRatio(dynamic value) {
    if (value is num) return (value / 100).clamp(0.0, 1.0);
    return ((double.tryParse(value?.toString() ?? '') ?? 0) / 100)
        .clamp(0.0, 1.0);
  }

  static String _capitalize(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }
}
