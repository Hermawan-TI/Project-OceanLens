import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/news.dart';
import '../services/service.dart';
import '../services/reading_service.dart';
import '../theme/app_theme.dart';
import '../widgets/bookmark_button.dart';
import '../widgets/common_widgets.dart';

class ArticleDetailScreenHomePage extends StatefulWidget {

  final News news;

  const ArticleDetailScreenHomePage({
    super.key,
    required this.news,
  });

  @override
  State<ArticleDetailScreenHomePage> createState() =>
      _ArticleDetailScreenHomePageState();
}

class _ArticleDetailScreenHomePageState
    extends State<ArticleDetailScreenHomePage> {

  late Future<News> detailFuture;
  late Future<Map<String, dynamic>> sentimentFuture;
  late final bool _isVideo;

  @override
  void initState() {
    super.initState();
    ReadingService.markAsRead(widget.news).catchError((_) {});

    _isVideo = _isVideoArticle(widget.news);
    if (_isVideo) {
      // Berita video (mis. 20.detik.com) belum didukung.
      detailFuture = Future.value(widget.news);
      sentimentFuture = Future.value(<String, dynamic>{});
      return;
    }

    // fetch detail article based on source (4 media)
    final src = widget.news.source.toLowerCase();
    final articleUrl = widget.news.link.isNotEmpty ? widget.news.link : widget.news.url;
    if (src.contains('tribun')) {
      detailFuture = ApiService.scrapingTribun(articleUrl).then(_withOriginalArticleUrl);
    } else if (src.contains('tempo')) {
      detailFuture = ApiService.scrapingTempo(articleUrl).then(_withOriginalArticleUrl);
    } else if (src.contains('kompas')) {
      detailFuture = ApiService.scrapingKompas(articleUrl).then(_withOriginalArticleUrl);
    } else {
      // default: Detik
      detailFuture = ApiService.scrapingDetik_url(articleUrl).then(_withOriginalArticleUrl);
    }

    sentimentFuture = Future.value(<String, dynamic>{});
    print("source: ${widget.news.source}  |  url: ${widget.news.link}");
  }

  News _withOriginalArticleUrl(News detail) {
    final articleUrl = widget.news.link.isNotEmpty ? widget.news.link : widget.news.url;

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

  /// Deteksi berita berupa video berdasarkan URL (cek string, tanpa request).
  bool _isVideoArticle(News news) {
    final target = '${news.url} ${news.link}'.toLowerCase();
    return target.contains('20.detik.com') || target.contains('/video/');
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
        future: detailFuture,

        builder: (context, snapshot) {

          // Header (judul, source, gambar, waktu) langsung tampil dari data
          final news = snapshot.data ?? widget.news;
          final isLoading =
              snapshot.connectionState == ConnectionState.waiting;
          final hasError = snapshot.hasError;

          // Berita video: lewati analisis sentimen (konten kosong).
          if (!isLoading && !hasError && !_isVideo) {
            sentimentFuture = ApiService.analyzeSentiment(news.content ?? []);
          }

          return SingleChildScrollView(

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                // =========================
                // HEADER IMAGE
                // =========================

                Stack(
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
                          );
                        },

                        errorBuilder: (context, error, stackTrace) {
                          return ImagePlaceholder(
                            height: 220,
                            borderRadius: 0,
                            loading: isLoading,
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
                ),

                // =========================
                // CONTENT
                // =========================

                Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      // TITLE

                      Text(
                        news.title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // =========================
                      // META INFO
                      // =========================

                      Container(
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
                      ),

                      const SizedBox(height: 20),

                      if (_isVideo)
                        _videoNotSupported(news)
                      else if (isLoading)
                        Row(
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
                        )
                      else if (hasError)
                          const Text("Gagal memuat artikel")
                        else ...[

                            // =========================
                            // CONTENT ARTICLE
                            // =========================

                            if (news.content != null &&
                                news.content!.isNotEmpty)

                              ...List.generate(
                                news.content!.length,
                                    (index) {

                                  final paragraph =
                                  news.content![index];

                                  return Padding(
                                    padding: const EdgeInsets.only(
                                      bottom: 16,
                                    ),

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

                            // fallback
                            if (news.content == null ||
                                news.content!.isEmpty)

                              const Text(
                                "Konten artikel tidak tersedia.",
                              ),

                            const SizedBox(height: 24),

                            // =========================
                            // SENTIMENT
                            // =========================

                            FutureBuilder<Map<String, dynamic>>(
                              future: sentimentFuture,

                              builder: (context, sentimentSnapshot) {

                                // loading
                                if (sentimentSnapshot.connectionState ==
                                    ConnectionState.waiting) {

                                  return Container(
                                    padding: const EdgeInsets.all(12),

                                    decoration: BoxDecoration(
                                      color: AppColors.white,
                                      borderRadius: BorderRadius.circular(12),
                                    ),

                                    child: Row(
                                      children: [

                                        const SizedBox(
                                          width: 18,
                                          height: 18,

                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        ),

                                        const SizedBox(width: 12),

                                        Text(
                                          "Menganalisis sentimen...",
                                          style: TextStyle(
                                            color: AppColors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }

                                // error
                                if (sentimentSnapshot.hasError ||
                                    !sentimentSnapshot.hasData) {

                                  return Container(
                                    padding: const EdgeInsets.all(12),

                                    decoration: BoxDecoration(
                                      color: AppColors.white,
                                      borderRadius: BorderRadius.circular(12),
                                    ),

                                    child: const Text(
                                      "Gagal memuat sentimen",
                                    ),
                                  );
                                }

                                final sentimentData =
                                sentimentSnapshot.data!;

                                final data =
                                sentimentData["data"]["data"];

                                final distribution =
                                data["distribution"];

                                final sentiment =
                                data["sentiment"];

                                final positive =
                                    (distribution["positive"] as num)
                                        .toDouble() / 100;

                                final negative =
                                    (distribution["negative"] as num)
                                        .toDouble() / 100;

                                const double neutral = 0.0;

                                return Container(
                                  padding: const EdgeInsets.all(12),

                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(12),
                                  ),

                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,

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
                                        sentiment,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,

                                          color: sentiment == "POSITIF"
                                              ? Colors.green
                                              : Colors.red,
                                        ),
                                      ),

                                      const SizedBox(height: 12),

                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,

                                        children: [

                                          Text(
                                            'Positif ${(positive * 100).toStringAsFixed(0)}%',
                                            style: TextStyle(
                                              fontSize: 10,
                                              color: AppColors.grey,
                                            ),
                                          ),

                                          Text(
                                            'Negatif ${(negative * 100).toStringAsFixed(0)}%',
                                            style: TextStyle(
                                              fontSize: 10,
                                              color: AppColors.grey,
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 8),

                                      SentimentBar(
                                        positive: positive,
                                        neutral: neutral,
                                        negative: negative,
                                        height: 8,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ], // tutup else (konten non-video)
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
}
