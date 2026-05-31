import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../services/service.dart';
import '../screens/article_detail_from_homepage.dart';
import '../models/news.dart';
import '../screens/search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<Map<String, dynamic>> headlineFuture;

  @override
  void initState() {
    super.initState();

    headlineFuture = ApiService.getData_homepage();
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
          Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            child: IconButton(
              icon: Icon(Icons.search, color: AppColors.black, size: 20),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SearchScreen()),
                );
              },
            ),
          ),
          Container(
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            child: IconButton(
              icon: Icon(Icons.notifications_outlined, color: AppColors.black, size: 20),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Selamat pagi, User', style: TextStyle(color: AppColors.grey, fontSize: 13)),
                  const Text(
                    'Apa yang terjadi hari ini?',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Update banner
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text('UPDATE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'EKSKLUSIF: Wawancara Mendalam ...',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                    child: const Icon(Icons.arrow_forward, size: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Featured article atau headline article
            FutureBuilder<Map<String, dynamic>>(
              future: headlineFuture,

              builder: (context, snapshot) {

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SizedBox(
                    width: double.infinity,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                if (!snapshot.hasData) {
                  return const SizedBox();
                }

                final data = snapshot.data!;
                final data_newsHeadline = data['data_headline'];
                //final data_PopularNews = data['data_popular_news'];
                final List<News> data_PopularNews =
                (data['data_popular_news'] as List)
                    .map((e) => News.fromJson(e))
                    .toList();
                final data_latestNews_tribun = data['data_latestNews_tribun'];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Berita utama
                    InkWell(
                      onTap: () {
                        //print("CLICK HEADLINE");
                        //print(data_newsHeadline);

                        final news = News(
                          title: data_newsHeadline['title'],
                          source: data_newsHeadline['source'],
                          link: data_newsHeadline['link'] ?? '',
                          url: data_newsHeadline['link'] ?? '',
                          pubDate: data_newsHeadline['pubDate'],
                          image: data_newsHeadline['image'],
                          content: [],
                        );
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ArticleDetailScreenHomePage(news: news),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(16),
                                  ),
                                  child: Image.network(
                                    data_newsHeadline['image'],
                                    height: 160,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  top: 10,
                                  right: 10,
                                  child: Row(
                                    children: [
                                      TagChip(
                                        label: 'Headline',
                                        bgColor: const Color(0xFFD4A017),
                                        textColor: AppColors.white,
                                      ),
                                      const SizedBox(width: 4),
                                      TagChip(
                                        label: 'Detik',
                                        bgColor: const Color(0xFF8B7355),
                                        textColor: AppColors.white,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    data_newsHeadline['title'],
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 10,
                                        backgroundColor: AppColors.primary,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        'Detik',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: AppColors.grey,
                                        ),
                                      ),
                                      Text(
                                        ' · ${data_newsHeadline['pubDate']}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: AppColors.grey,
                                        ),
                                      ),
                                      const Spacer(),
                                      Icon(
                                        Icons.bookmark_border,
                                        size: 20,
                                        color: AppColors.grey,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Berita Populer
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Berita Terpopuler',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Row(
                            children: [
                              Text(
                                'Semua',
                                style: TextStyle(
                                  color: AppColors.grey,
                                  fontSize: 13,
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward,
                                size: 14,
                                color: AppColors.grey,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // data berita populer
                    SizedBox(
                      height: 170,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: data_PopularNews.length,
                        itemBuilder: (context, index) {
                          final news = data_PopularNews[index];

                          return _popularNewsCard(news);
                        },
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Berita terbaru
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Terbaru', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.lightGrey),
                          ),
                          child: const Text('Filter', style: TextStyle(fontSize: 12)),
                        ),
                      ],
                    ),

                    // data berita terbaru
                    const SizedBox(height: 10),
                    _newsItem('Tribun', data_latestNews_tribun[0]['pubDate'], data_latestNews_tribun[0]['title'], data_latestNews_tribun[0]['image'], data_latestNews_tribun[0]['link'], 'Negatif 95%', AppColors.negative),
                    const SizedBox(height: 8),
                    _newsItem('Tribun', data_latestNews_tribun[1]['pubDate'], data_latestNews_tribun[1]['title'], data_latestNews_tribun[1]['image'], data_latestNews_tribun[1]['link'], 'Positif 85%', AppColors.positive),
                    const SizedBox(height: 8),
                    _newsItem('Tribun', data_latestNews_tribun[2]['pubDate'], data_latestNews_tribun[2]['title'], data_latestNews_tribun[2]['image'], data_latestNews_tribun[2]['link'], 'Positif 95%', AppColors.positive),
                    const SizedBox(height: 8),
                    _newsItem('Tribun', data_latestNews_tribun[3]['pubDate'], data_latestNews_tribun[3]['title'], data_latestNews_tribun[3]['image'], data_latestNews_tribun[3]['link'], 'Positif 95%', AppColors.positive),
                  ],
                );

              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _popularNewsCard(News news) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ArticleDetailScreenHomePage(
              news: news,
            ),
          ),
        );
      },
      child: Container(
        width: 140,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Image.network(
                news.image,
                height: 90,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                news.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _newsItem(
      String source,
      String time,
      String title,
      String image,
      String link,
      String sentiment,
      Color sentimentColor) {
    return InkWell(
      onTap: () {
        // Build a News object from the provided parameters.
        final news = News(
          title: title,
          source: source,
          link: link,
          url: link,
          pubDate: time,
          image: image,
          content: [],
        );
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ArticleDetailScreenHomePage(news: news)),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                image,
                width: 70,
                height: 70,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(radius: 8, backgroundColor: AppColors.primary),
                      const SizedBox(width: 4),
                      Text(source, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                      Text(' · $time', style: TextStyle(fontSize: 11, color: AppColors.grey)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: sentimentColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(sentiment, style: TextStyle(fontSize: 11, color: sentimentColor, fontWeight: FontWeight.w600)),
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

