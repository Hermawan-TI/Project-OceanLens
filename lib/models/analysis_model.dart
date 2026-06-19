import 'topic_model.dart';

class AnalysisSummary {
  final int totalTopics;
  final int totalArticles;
  final int totalSources;
  final int analyzedTexts;
  final SentimentSummary? overallSentiment;
  final List<SourceSentimentSummary> sourceSentiments;
  final List<TopicModel> topTopics;

  AnalysisSummary({
    required this.totalTopics,
    required this.totalArticles,
    required this.totalSources,
    required this.analyzedTexts,
    required this.overallSentiment,
    required this.sourceSentiments,
    required this.topTopics,
  });
}

class SentimentSummary {
  final String sentiment;
  final double positive;
  final double negative;

  SentimentSummary({
    required this.sentiment,
    required this.positive,
    required this.negative,
  });
}

class SourceSentimentSummary {
  final String source;
  final int articleCount;
  final SentimentSummary? sentiment;

  SourceSentimentSummary({
    required this.source,
    required this.articleCount,
    required this.sentiment,
  });
}
