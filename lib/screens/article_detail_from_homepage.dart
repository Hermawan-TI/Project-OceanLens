import 'package:flutter/material.dart';
import '../models/news.dart';
import '../services/service.dart';
import '../theme/app_theme.dart';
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

  @override
  void initState() {
    super.initState();

    // fetch detail article di page ini
    // detailFuture = ApiService.scrapingDetik_url(
    //   widget.news.link,
    // );
    if (widget.news.source.toLowerCase().contains('tribun')) {
      detailFuture = ApiService.scrapingTribun(widget.news.link);
    } else if (widget.news.source.toLowerCase().contains('detik')){
      detailFuture = ApiService.scrapingDetik_url(widget.news.link);
    } else {
      // default to Detik scraper (or generic scraper)
      detailFuture = ApiService.scrapingDetik_url(widget.news.link);
    }
    print("url in detail page:");
    print(widget.news.link);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: const OceanLensLogo(),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {},
          ),
        ],
      ),

      body: FutureBuilder<News>(
        future: detailFuture,

        builder: (context, snapshot) {

          // loading
          if (snapshot.connectionState == ConnectionState.waiting) {

            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // error
          if (snapshot.hasError) {

            return const Center(
              child: Text(
                "Gagal memuat artikel",
              ),
            );
          }

          // kosong
          if (!snapshot.hasData) {

            return const Center(
              child: Text(
                "Data tidak tersedia",
              ),
            );
          }

          final news = snapshot.data!;
          print("Log News: ");
          print(news.content.runtimeType);
          print(news.content);
          print(news);

          sentimentFuture = ApiService.analyzeSentiment(
            news.content ?? [],
          );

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

                        fit: BoxFit.cover,

                        errorBuilder: (context, error, stackTrace) {

                          return const CheckeredImage(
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

                            Icon(
                              Icons.history,
                              color: AppColors.grey,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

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