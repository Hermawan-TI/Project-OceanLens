import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/service.dart';
import '../services/reading_service.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/bookmark_button.dart';
import '../models/news.dart';

class ArticleDetailScreen extends StatefulWidget {
  final News news;

  const ArticleDetailScreen({
    super.key,
    required this.news,
  });

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  late final Future<News> _detailFuture;
  late final Future<Map<String, dynamic>> _sentimentFuture;
  late final bool _isVideo;

  @override
  void initState() {
    super.initState();
    _isVideo = _isVideoArticle(widget.news);
    ReadingService.markAsRead(widget.news).catchError((_) {});

    if (_isVideo) {
      // Berita video (mis. 20.detik.com) belum didukung. Lewati scraping &
      // analisis sentimen supaya tidak ada request jaringan yang sia-sia.
      _detailFuture = Future.value(widget.news);
      _sentimentFuture = Future.value(<String, dynamic>{});
      return;
    }

    _detailFuture = _loadDetailNews(widget.news);
    _sentimentFuture = _detailFuture.then(
          (news) {
        return ApiService.analyzeSentiment(news.content ?? []);
      },
    ).catchError(
          (_) => <String, dynamic>{},
    );
  }

  /// Deteksi berita berupa video berdasarkan URL (cek string, tanpa request).
  /// 20.detik.com adalah portal video Detik; segmen `/video/` dipakai banyak
  /// media lain (Kompas, Tribun, Tempo) untuk konten video.
  bool _isVideoArticle(News news) {
    final target = '${news.url} ${news.link}'.toLowerCase();
    return target.contains('20.detik.com') || target.contains('/video/');
  }

  Future<News> _loadDetailNews(News news) {
    final source = news.source.toLowerCase();
    final articleUrl = _articleUrl(news);

    if (articleUrl.isEmpty) {
      return Future.value(news);
    }

    if (source.contains('tempo')) {
      return ApiService.scrapingTempo(articleUrl).then(
            (detail) => _withOriginalArticleUrl(detail, news),
      );
    }

    if (source.contains('tribun')) {
      return ApiService.scrapingTribun(articleUrl).then(
            (detail) => _withOriginalArticleUrl(detail, news),
      );
    }

    if (source.contains('kompas')) {
      return ApiService.scrapingKompas(articleUrl).then(
            (detail) => _withOriginalArticleUrl(detail, news),
      );
    }

    // default: Detik — samakan dengan path homepage agar source apa pun
    // tetap di-scrape, bukan menampilkan "Konten tidak tersedia".
    return ApiService.scrapingDetik_url(articleUrl).then(
          (detail) => _withOriginalArticleUrl(detail, news),
    );
  }

  String _articleUrl(News news) {
    // Hasil /search mengisi `link` dengan URL redirect Google News RSS
    // (news.google.com/rss/...) yang tidak bisa di-scrape. `url` berisi URL
    // artikel asli, jadi utamakan itu.
    if (news.url.isNotEmpty) return news.url;
    return news.link;
  }

  News _withOriginalArticleUrl(News detail, News original) {
    final articleUrl = _articleUrl(original);

    return News(
      title: detail.title,
      source: detail.source,
      link: detail.link.isNotEmpty ? detail.link : articleUrl,
      url: detail.url.isNotEmpty ? detail.url : articleUrl,
      pubDate: detail.pubDate,
      content: detail.content,
      image: detail.image,
    );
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

      body: FutureBuilder<News>(
        future: _detailFuture,
        builder: (context, snapshot) {
          final news = snapshot.data ?? widget.news;
          final isLoading = snapshot.connectionState == ConnectionState.waiting;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _headerImage(news),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        news.title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _metaInfo(news),
                      const SizedBox(height: 20),
                      if (_isVideo)
                        _videoNotSupported(news)
                      else if (isLoading)
                        _loadingContent()
                      else if (snapshot.hasError)
                          const Text("Gagal memuat detail berita.")
                        else
                          _articleContent(news),
                      if (!_isVideo && !isLoading && !snapshot.hasError) ...[
                        const SizedBox(height: 24),
                        _sentimentCard(),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _headerImage(News news) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(0),
          child: Image.network(
            news.image,
            height: 220,
            width: double.infinity,
            cacheHeight: 440,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return const ImagePlaceholder(
                height: 220,
                borderRadius: 0,
                loading: true,
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return const ImagePlaceholder(
                height: 220,
                borderRadius: 0,
              );
            },
          ),
        ),
        Positioned(
          top: 12,
          left: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: AppColors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              news.source.toUpperCase(),
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _metaInfo(News news) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.article,
              size: 18,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  news.source,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                Text(
                  news.pubDate,
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          BookmarkButton(news: news),
        ],
      ),
    );
  }

  Widget _loadingContent() {
    return Row(
      children: [
        const SizedBox(
          width: 18,
          height: 18,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
        const SizedBox(width: 12),
        Text(
          "Memuat detail berita...",
          style: TextStyle(color: AppColors.grey),
        ),
      ],
    );
  }

  Widget _videoNotSupported(News news) {
    final url = news.url.isNotEmpty ? news.url : news.link;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.smart_display_outlined,
              color: AppColors.primary,
              size: 24,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Konten Video',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            'Berita ini berupa video dan belum didukung di aplikasi. '
                'Kamu bisa menontonnya langsung di situs sumbernya.',
            style: TextStyle(fontSize: 13, height: 1.5, color: AppColors.grey),
          ),
          if (url.isNotEmpty) ...[
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: url));
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Tautan video disalin')),
                  );
                },
                icon: const Icon(Icons.link, size: 18),
                label: const Text('Salin Tautan Video'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.black,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _articleContent(News news) {
    if (news.content == null || news.content!.isEmpty) {
      return const Text("Konten artikel tidak tersedia.");
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(
        news.content!.length,
            (index) {
          final paragraph = news.content![index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              paragraph,
              style: const TextStyle(
                fontSize: 14,
                height: 1.7,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _sentimentCard() {
    return FutureBuilder<Map<String, dynamic>>(
      future: _sentimentFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _sentimentContainer(
            Row(
              children: [
                const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 12),
                Text(
                  "Menganalisis sentimen...",
                  style: TextStyle(color: AppColors.grey),
                ),
              ],
            ),
          );
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return _sentimentContainer(
            const Text("Gagal memuat sentimen"),
          );
        }

        final sentimentResult = _parseSentiment(snapshot.data!);

        if (sentimentResult == null) {
          return _sentimentContainer(
            const Text("Gagal memuat sentimen"),
          );
        }

        return _sentimentContainer(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'SENTIMEN PEMBERITAAN',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                sentimentResult.sentiment,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _sentimentColor(sentimentResult.sentiment),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Positif ${(sentimentResult.positive * 100).toStringAsFixed(0)}%',
                    style: TextStyle(fontSize: 10, color: AppColors.grey),
                  ),
                  Text(
                    'Negatif ${(sentimentResult.negative * 100).toStringAsFixed(0)}%',
                    style: TextStyle(fontSize: 10, color: AppColors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _positiveNegativeBar(
                positive: sentimentResult.positive,
                negative: sentimentResult.negative,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _sentimentContainer(Widget child) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }

  Widget _positiveNegativeBar({
    required double positive,
    required double negative,
  }) {
    final total = positive + negative;
    final positiveRatio = total <= 0 ? 0.5 : positive / total;

    return LayoutBuilder(
      builder: (context, constraints) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: Row(
            children: [
              Container(
                width: constraints.maxWidth * positiveRatio,
                height: 8,
                color: AppColors.positive,
              ),
              Container(
                width: constraints.maxWidth * (1 - positiveRatio),
                height: 8,
                color: AppColors.negative,
              ),
            ],
          ),
        );
      },
    );
  }

  _SentimentResult? _parseSentiment(Map<String, dynamic> response) {
    final dataWrapper = response['data'];
    if (dataWrapper is! Map) return null;

    final data = dataWrapper['data'];
    if (data is! Map) return null;

    final distribution = data['distribution'];
    if (distribution is! Map) return null;

    final positive = _percentageToRatio(distribution['positive']);
    final negative = _percentageToRatio(distribution['negative']);

    return _SentimentResult(
      sentiment: data['sentiment']?.toString() ?? 'TIDAK DIKETAHUI',
      positive: positive,
      negative: negative,
    );
  }

  double _percentageToRatio(dynamic value) {
    if (value is num) return (value / 100).clamp(0.0, 1.0);
    return ((double.tryParse(value?.toString() ?? '') ?? 0) / 100)
        .clamp(0.0, 1.0);
  }

  Color _sentimentColor(String sentiment) {
    final value = sentiment.toUpperCase();

    if (value.contains('POSITIF')) return Colors.green;
    if (value.contains('NEGATIF')) return Colors.red;
    return AppColors.grey;
  }
}

class _SentimentResult {
  final String sentiment;
  final double positive;
  final double negative;

  const _SentimentResult({
    required this.sentiment,
    required this.positive,
    required this.negative,
  });
}
