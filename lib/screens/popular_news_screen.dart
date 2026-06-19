import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../models/news.dart';
import '../services/service.dart';
import 'article_detail_from_homepage.dart';

/// Data dari endpoint /popular_news_page.
class PopularNewsScreen extends StatefulWidget {
  const PopularNewsScreen({super.key});

  @override
  State<PopularNewsScreen> createState() => _PopularNewsScreenState();
}

/// 4 media yang didukung endpoint popular news. Default: Detik.
const _kMediaOptions = <String>['detik', 'tempo', 'tribun', 'kompas'];

class _PopularNewsScreenState extends State<PopularNewsScreen> {
  String _media = 'detik';
  late Future<List<News>> _future;

  @override
  void initState() {
    super.initState();
    _future = ApiService.getPopularNews(media: _media);
  }

  void _reload() {
    setState(() {
      _future = ApiService.getPopularNews(media: _media);
    });
  }

  void _onMediaChanged(String? media) {
    if (media == null || media == _media) return;
    setState(() {
      _media = media;
      _future = ApiService.getPopularNews(media: _media);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: BackButton(color: AppColors.black),
        title: Text(
          'Berita Terpopuler',
          style: TextStyle(
            color: AppColors.black,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _MediaDropdown(value: _media, onChanged: _onMediaChanged),
          ),
        ],
      ),
      body: FutureBuilder<List<News>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return _errorState();
          }

          final items = snapshot.data ?? [];
          if (items.isEmpty) {
            return _emptyState();
          }

          return RefreshIndicator(
            onRefresh: () async => _reload(),
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) =>
                  _PopularCard(news: items[index], rank: index + 1),
            ),
          );
        },
      ),
    );
  }

  Widget _errorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_rounded, size: 40, color: AppColors.grey),
            const SizedBox(height: 12),
            Text(
              'Gagal memuat berita terpopuler',
              style: TextStyle(color: AppColors.grey, fontSize: 14),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _reload,
              icon: const Icon(Icons.refresh, size: 18),
              label: const Text('Coba Lagi'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Text(
        'Belum ada berita terpopuler.',
        style: TextStyle(color: AppColors.grey, fontSize: 14),
      ),
    );
  }
}

/// Dropdown
class _MediaDropdown extends StatelessWidget {
  final String value;
  final ValueChanged<String?> onChanged;

  const _MediaDropdown({required this.value, required this.onChanged});

  String _label(String m) => m[0].toUpperCase() + m.substring(1);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 6, 8, 6),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withOpacity(0.35)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isDense: true,
          icon: Icon(Icons.expand_more_rounded, size: 18, color: AppColors.primary),
          borderRadius: BorderRadius.circular(14),
          dropdownColor: AppColors.white,
          style: TextStyle(
            color: AppColors.black,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
          selectedItemBuilder: (context) => _kMediaOptions
              .map(
                (m) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.public_rounded, size: 15, color: AppColors.primary),
                const SizedBox(width: 6),
                Text(_label(m)),
              ],
            ),
          )
              .toList(),
          items: _kMediaOptions
              .map(
                (m) => DropdownMenuItem(
              value: m,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    m == value
                        ? Icons.radio_button_checked_rounded
                        : Icons.radio_button_unchecked_rounded,
                    size: 16,
                    color: m == value ? AppColors.primary : AppColors.grey,
                  ),
                  const SizedBox(width: 8),
                  Text(_label(m)),
                ],
              ),
            ),
          )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _PopularCard extends StatelessWidget {
  final News news;
  final int rank;

  const _PopularCard({required this.news, required this.rank});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ArticleDetailScreenHomePage(news: news),
            ),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.lightGrey),
          ),
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Thumbnail + badge peringkat
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      news.image,
                      width: 84,
                      height: 84,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const CheckeredImage(
                        width: 84,
                        height: 84,
                        borderRadius: 10,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 6,
                    left: 6,
                    child: Container(
                      width: 22,
                      height: 22,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Text(
                        '$rank',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              // Judul + waktu
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      news.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.schedule_rounded,
                          size: 13,
                          color: AppColors.grey,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            news.pubDate,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.grey,
                            ),
                          ),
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
    );
  }
}
