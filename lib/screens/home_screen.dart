import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/bookmark_button.dart';
import '../widgets/common_widgets.dart';
import '../services/service.dart';
import '../services/auth_service.dart';
import '../screens/article_detail_from_homepage.dart';
import '../models/news.dart';
import '../screens/search_screen.dart';
import '../screens/popular_news_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<Map<String, dynamic>> headlineFuture;

  String selected_source = "kompas";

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
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting
            _greetingHeader(),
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
                final data_latestNews_detik = data['data_latestNews_detik'];
                final data_latestNews_kompas = data['data_latestNews_kompas'];
                final data_latestNews_tempo = data['data_latestNews_tempo'];
                final headlineNews = News(
                  title: data_newsHeadline['title'],
                  source: data_newsHeadline['source'],
                  link: data_newsHeadline['link'] ?? '',
                  url: data_newsHeadline['link'] ?? '',
                  pubDate: data_newsHeadline['pubDate'],
                  image: data_newsHeadline['image'],
                  content: const [],
                );
                final komentarTerbanyak =
                data_newsHeadline['komentarTerbanyak'] as Map<String, dynamic>?;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Sorotan — berita dengan komentar terbanyak
                    _sorotanBanner(komentarTerbanyak),
                    const SizedBox(height: 16),
                    // Berita utama
                    InkWell(
                      onTap: () {
                        //print("CLICK HEADLINE");
                        //print(data_newsHeadline);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ArticleDetailScreenHomePage(news: headlineNews),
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
                                      BookmarkButton(news: headlineNews),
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
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const PopularNewsScreen(),
                              ),
                            );
                          },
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
                          padding: const EdgeInsets.fromLTRB(10, 6, 8, 6),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.primary.withOpacity(0.35)),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: selected_source,
                              isDense: true,
                              icon: Icon(Icons.expand_more_rounded, size: 18, color: AppColors.primary),
                              borderRadius: BorderRadius.circular(14),
                              dropdownColor: AppColors.white,
                              style: TextStyle(fontSize: 13, color: AppColors.black, fontWeight: FontWeight.w600),
                              selectedItemBuilder: (context) => const ['kompas', 'detik', 'tribun', 'tempo']
                                  .map((m) => Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.public_rounded, size: 15, color: AppColors.primary),
                                  const SizedBox(width: 6),
                                  Text(m[0].toUpperCase() + m.substring(1)),
                                ],
                              ))
                                  .toList(),
                              items: ['kompas', 'detik', 'tribun', 'tempo']
                                  .map((m) => DropdownMenuItem(
                                value: m,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      m == selected_source
                                          ? Icons.radio_button_checked_rounded
                                          : Icons.radio_button_unchecked_rounded,
                                      size: 16,
                                      color: m == selected_source ? AppColors.primary : AppColors.grey,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(m[0].toUpperCase() + m.substring(1)),
                                  ],
                                ),
                              ))
                                  .toList(),
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() => selected_source = val);
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),

                    // data berita terbaru — dinamis berdasarkan selected_source
                    const SizedBox(height: 10),
                    Builder(builder: (_) {
                      final List<dynamic> latestNews;
                      final String sourceName;
                      switch (selected_source) {
                        case 'detik':
                          latestNews = data_latestNews_detik as List<dynamic>;
                          sourceName = 'Detik';
                          break;
                        case 'tribun':
                          latestNews = data_latestNews_tribun as List<dynamic>;
                          sourceName = 'Tribun';
                          break;
                        case 'tempo':
                          latestNews = data_latestNews_tempo as List<dynamic>;
                          sourceName = 'Tempo';
                          break;
                        case 'kompas':
                        default:
                          latestNews = data_latestNews_kompas as List<dynamic>;
                          sourceName = 'Kompas';
                          break;
                      }
                      return Column(
                        children: List.generate(
                          latestNews.length > 4 ? 4 : latestNews.length,
                              (i) => Padding(
                            padding: EdgeInsets.only(bottom: i < (latestNews.length > 4 ? 4 : latestNews.length) - 1 ? 8 : 0),
                            child: _newsItem(
                              sourceName,
                              latestNews[i]['pubDate'] ?? '',
                              latestNews[i]['title'] ?? '',
                              latestNews[i]['image'] ?? '',
                              latestNews[i]['link'] ?? '',
                              'Terbaru',
                              AppColors.primary,
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                );

              },
            ),
          ],
        ),
      ),
    );
  }

  // =========================
  // GREETING HEADER (dinamis: waktu + nama user + tanggal)
  // =========================
  Widget _greetingHeader() {
    final now = DateTime.now();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _formatDateId(now),
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${_greetingText(now.hour)}, ${_firstName()}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Apa yang terjadi hari ini?',
                  style: TextStyle(color: AppColors.grey, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.18),
              shape: BoxShape.circle,
            ),
            child: Icon(
              _greetingIcon(now.hour),
              color: AppColors.darkGrey,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  String _greetingText(int hour) {
    if (hour < 11) return 'Selamat Pagi';
    if (hour < 15) return 'Selamat Siang';
    if (hour < 18) return 'Selamat Sore';
    return 'Selamat Malam';
  }

  IconData _greetingIcon(int hour) {
    if (hour < 11) return Icons.wb_sunny_outlined;
    if (hour < 15) return Icons.wb_sunny;
    if (hour < 18) return Icons.wb_twilight;
    return Icons.nightlight_round;
  }

  String _firstName() {
    final display = AuthService.currentUser?.displayName?.trim();
    if (display == null || display.isEmpty) return 'Pembaca';
    return display.split(' ').first;
  }

  String _formatDateId(DateTime d) {
    const days = [
      'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu',
    ];
    const months = [
      'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember',
    ];
    return '${days[d.weekday - 1]}, ${d.day} ${months[d.month - 1]} ${d.year}';
  }

  // =========================
  // SOROTAN — berita dengan komentar terbanyak
  // =========================
  Widget _sorotanBanner(Map<String, dynamic>? komentar) {
    if (komentar == null) return const SizedBox.shrink();

    final title = komentar['title']?.toString() ?? '';
    final link = komentar['link']?.toString() ?? '';
    if (title.isEmpty) return const SizedBox.shrink();

    const accent = Color(0xFFB68A00); // amber gelap, kontras di atas putih

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: link.isEmpty
          ? null
          : () {
        final news = News(
          title: title,
          source: _sourceFromUrl(link),
          link: link,
          url: link,
          pubDate: '',
          image: '',
          content: const [],
        );
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ArticleDetailScreenHomePage(news: news),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.lightGrey),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                Icons.forum_rounded,
                color: AppColors.darkGrey,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'KOMENTAR TERBANYAK',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                      color: accent,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      height: 1.25,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 12,
              color: AppColors.grey,
            ),
          ],
        ),
      ),
    );
  }

  /// Tebak sumber dari URL agar layar detail memilih scraper yang tepat.
  /// Cocok dengan logika dispatch di ArticleDetailScreenHomePage (default: detik).
  String _sourceFromUrl(String url) {
    final u = url.toLowerCase();
    if (u.contains('tribun')) return 'tribun';
    if (u.contains('tempo')) return 'tempo';
    if (u.contains('kompas')) return 'kompas';
    return 'detik';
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
          color: AppColors.white,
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

