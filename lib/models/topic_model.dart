import 'package:cloud_firestore/cloud_firestore.dart';

class TopicArticle {
  final String source;
  final String title;
  final String link;
  final String thumbnail;

  TopicArticle({
    required this.source,
    required this.title,
    required this.link,
    required this.thumbnail,
  });

  factory TopicArticle.fromMap(Map<String, dynamic> map) {
    return TopicArticle(
      source: map['source']?.toString() ?? '',
      title: map['title']?.toString() ?? '',
      link: map['link']?.toString() ?? '',
      thumbnail: _firstString([
        map['thumbnail'],
        map['thumbnails'],
        map['image'],
      ]),
    );
  }

  static String _firstString(List<dynamic> values) {
    for (final value in values) {
      if (value is List) {
        final item = value
            .map((item) => item.toString())
            .firstWhere((item) => item.isNotEmpty, orElse: () => '');
        if (item.isNotEmpty) return item;
      } else {
        final item = value?.toString() ?? '';
        if (item.isNotEmpty) return item;
      }
    }

    return '';
  }
}

class TopicModel {
  final int topicId;
  final String label;
  final int articleCount;
  final int mediaCount;
  final List<String> keywords;
  final List<String> sources;
  final List<TopicArticle> articles;
  final DateTime? createdAt;

  TopicModel({
    required this.topicId,
    required this.label,
    required this.articleCount,
    required this.mediaCount,
    required this.keywords,
    required this.sources,
    required this.articles,
    required this.createdAt,
  });

  factory TopicModel.fromFirestore(
      DocumentSnapshot<Map<String, dynamic>> document,
      ) {
    final data = document.data() ?? {};

    return TopicModel(
      topicId: _toInt(data['topic_id']),
      label: data['label']?.toString() ?? '',
      articleCount: _toInt(data['article_count']),
      mediaCount: _toInt(data['media_count']),
      keywords: _toStringList(data['keywords']),
      sources: _toStringList(data['sources']),
      articles: _toArticleList(
        data['articles'],
        links: data['links'] ?? data['link'],
        thumbnails: data['thumbnails'] ?? data['thumbnail'],
      ),
      createdAt: _toDateTime(data['created_at']),
    );
  }

  static int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static List<String> _toStringList(dynamic value) {
    if (value is! List) return [];
    return value
        .map((item) => item.toString())
        .where((item) => item.isNotEmpty)
        .toList();
  }

  static List<TopicArticle> _toArticleList(
      dynamic value, {
        dynamic links,
        dynamic thumbnails,
      }) {
    if (value is! List) return [];

    final articles = <TopicArticle>[];

    for (var i = 0; i < value.length; i++) {
      final item = value[i];
      if (item is! Map) continue;

      final map = Map<String, dynamic>.from(item);
      if ((map['link']?.toString() ?? '').isEmpty) {
        map['link'] = _valueAt(links, i);
      }
      if ((map['thumbnail']?.toString() ?? '').isEmpty &&
          (map['thumbnails']?.toString() ?? '').isEmpty) {
        map['thumbnails'] = _valueAt(thumbnails, i);
      }

      final article = TopicArticle.fromMap(map);
      if (article.title.isNotEmpty) articles.add(article);
    }

    return articles;
  }

  static dynamic _valueAt(dynamic value, int index) {
    if (value is List && index < value.length) return value[index];
    if (value is! List) return value;
    return null;
  }

  static DateTime? _toDateTime(dynamic value) {
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is String) return DateTime.tryParse(value);
    return null;
  }
}
