import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../models/news.dart';

class ArticleDetailScreen extends StatelessWidget {

  final News news;

  const ArticleDetailScreen({
    super.key,
    required this.news,
  });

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

      body: SingleChildScrollView(

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // =========================
            // HEADER IMAGE
            // =========================

            Stack(
              children: [

                // sementara placeholder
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

                  if (news.content != null)

                    ...List.generate(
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

                  // fallback
                  if (news.content == null)

                    const Text(
                      "Konten artikel tidak tersedia.",
                    ),

                  const SizedBox(height: 24),

                  // =========================
                  // SENTIMENT
                  // =========================

                  Container(
                    padding: const EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        const Text(
                          'SENTIMEN PUBLIK',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [

                            Text(
                              'Positif 50%',
                              style: TextStyle(
                                fontSize: 10,
                                color: AppColors.grey,
                              ),
                            ),

                            Text(
                              'Netral 35%',
                              style: TextStyle(
                                fontSize: 10,
                                color: AppColors.grey,
                              ),
                            ),

                            Text(
                              'Negatif 15%',
                              style: TextStyle(
                                fontSize: 10,
                                color: AppColors.grey,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 4),

                        const SentimentBar(
                          positive: 0.5,
                          neutral: 0.35,
                          negative: 0.15,
                          height: 8,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}