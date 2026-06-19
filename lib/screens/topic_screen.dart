import 'dart:async';

import 'package:flutter/material.dart';

import '../models/news.dart';
import '../models/topic_model.dart';
import '../services/topic_service.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'article_detail_screen.dart';

class TopicScreen extends StatefulWidget {
  const TopicScreen({super.key});

  @override
  State<TopicScreen> createState() => _TopicScreenState();
}

class _TopicScreenState extends State<TopicScreen> {
  final Set<int> _expanded = {};
  final ValueNotifier<DateTime> _now = ValueNotifier<DateTime>(DateTime.now());
  late final Future<List<TopicModel>> _topicsFuture;
  Timer? _clockTimer;

  @override
  void initState() {
    super.initState();
    _topicsFuture = TopicService.getTopics();
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      _now.value = DateTime.now();
    });
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    _now.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: const OceanLensLogo(),
      ),
      body: FutureBuilder<List<TopicModel>>(
        future: _topicsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Gagal memuat topik'));
          }

          final topics = snapshot.data ?? [];

          if (topics.isEmpty) {
            return const Center(child: Text('Belum ada topik yang ditemukan'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Kluster Topik', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        Text('Dikelompokkan Otomatis Oleh AI', style: TextStyle(color: AppColors.grey, fontSize: 12)),
                      ],
                    ),
                    _realtimeClock(),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _statCard(Icons.layers, '${topics.length}', 'Total Topik'),
                    const SizedBox(width: 10),
                    _statCard(Icons.menu_book, '${_totalArticles(topics)}', 'Total Artikel', iconColor: Colors.indigo),
                    const SizedBox(width: 10),
                    _statCard(Icons.source, '${_totalMedia(topics)}', 'Total Media', iconColor: Colors.red),
                  ],
                ),
                const SizedBox(height: 16),
                ...List.generate(topics.length, (i) => _topicCard(topics[i], i)),
              ],
            ),
          );
        },
      ),
    );
  }

  int _totalArticles(List<TopicModel> topics) {
    return topics.fold(0, (total, topic) => total + topic.articleCount);
  }

  int _totalMedia(List<TopicModel> topics) {
    return topics
        .expand((topic) => topic.sources)
        .map((source) => source.trim().toLowerCase())
        .where((source) => source.isNotEmpty)
        .toSet()
        .length;
  }

  Widget _statCard(IconData icon, String value, String label, {Color? iconColor}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: iconColor ?? AppColors.darkGrey, size: 22),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(label, style: TextStyle(fontSize: 10, color: AppColors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _realtimeClock() {
    return ValueListenableBuilder<DateTime>(
      valueListenable: _now,
      builder: (context, now, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              _dateLabel(now),
              style: TextStyle(color: AppColors.grey, fontSize: 11),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _timeLabel(now),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ),
          ],
        );
      },
    );
  }

  String _dateLabel(DateTime value) {
    const months = [
      '',
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];

    return 'Hari ini, ${value.day} ${months[value.month]}';
  }

  String _timeLabel(DateTime value) {
    return '${_twoDigits(value.hour)}:${_twoDigits(value.minute)}:${_twoDigits(value.second)}';
  }

  String _twoDigits(int value) {
    return value.toString().padLeft(2, '0');
  }

  Widget _topicCard(TopicModel topic, int index) {
    final isExpanded = _expanded.contains(index);
    final imageUrl = _topicImageUrl(topic);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              if (imageUrl.isEmpty)
                const CheckeredImage(height: 100, borderRadius: 16)
              else
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    imageUrl,
                    height: 100,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const CheckeredImage(height: 100, borderRadius: 16);
                    },
                  ),
                ),
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text('HOT', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(topic.label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text(
                            '${topic.articleCount} Artikel · ${topic.mediaCount} Media',
                            style: TextStyle(color: AppColors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () => setState(() {
                        if (isExpanded) {
                          _expanded.remove(index);
                        } else {
                          _expanded.add(index);
                        }
                      }),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.lightGrey),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
                if (isExpanded) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.lightBlue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('KATA KUNCI', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: topic.keywords
                              .map((keyword) => TagChip(
                            label: keyword,
                            bgColor: AppColors.white,
                            textColor: AppColors.black,
                          ))
                              .toList(),
                        ),
                        const SizedBox(height: 10),
                        const Text('SUMBER MEDIA', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            ...topic.sources.map((source) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(source, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                            )),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Text('ARTIKEL TERKAIT', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                        const SizedBox(height: 8),
                        ...topic.articles.map((article) => _relatedArticleItem(article, topic)),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _capitalize(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }

  String _topicImageUrl(TopicModel topic) {
    if (topic.articles.isEmpty) return '';
    return topic.articles.first.thumbnail;
  }

  Widget _relatedArticleItem(TopicArticle article, TopicModel topic) {
    final canOpen = article.link.isNotEmpty;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.lightGrey),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: canOpen ? () => _openArticleDetail(article, topic) : null,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.24),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _capitalize(article.source),
                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    article.title,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, height: 1.35),
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  canOpen ? Icons.chevron_right : Icons.link_off,
                  size: 18,
                  color: canOpen ? AppColors.darkGrey : AppColors.grey,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openArticleDetail(TopicArticle article, TopicModel topic) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ArticleDetailScreen(
          news: News(
            title: article.title,
            source: article.source,
            link: article.link,
            url: article.link,
            pubDate: topic.createdAt?.toIso8601String() ?? '',
            content: const [],
            image: article.thumbnail,
          ),
        ),
      ),
    );
  }
}
