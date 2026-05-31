import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../services/service.dart';
import '../models/news.dart';
import 'article_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List<dynamic> _news = [];
  bool _loading = false;
  String _query = '';

  Future<void> _search() async {
    if (_query.isEmpty) return;
    setState(() => _loading = true);
    try {
      final data = await ApiService.searchNews(_query);
      setState(() => _news = data);
    } catch (e) {
      print(e);
    }
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: const Text('Cari Berita'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: _search,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (value) => _query = value,
              onSubmitted: (_) => _search(),
              decoration: InputDecoration(
                hintText: 'Masukkan kata kunci...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    setState(() {
                      _query = '';
                      _news = [];
                    });
                  },
                ),
              ),
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.72,
              ),
              itemCount: _news.length,
              itemBuilder: (context, index) => _newsCard(_news[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _newsCard(News news) {
    return GestureDetector(
      onTap: () async {
        // Navigate to article detail similar to news feed handling
        News detailNews = news;
        try {
          if (news.source.toLowerCase().contains('tempo')) {
            detailNews = await ApiService.scrapingTempo(news.url);
          } else if (news.source.toLowerCase().contains('detik')) {
            detailNews = await ApiService.scrapingDetik(news);
          } else if (news.source.toLowerCase().contains('tribunnews')) {
            detailNews = await ApiService.scrapingTribun(news.url);
          } else if (news.source.toLowerCase().contains('kompas')) {
            detailNews = await ApiService.scrapingKompas(news.url);
          }
        } catch (e) {
          print(e);
        }
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ArticleDetailScreen(news: detailNews)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(news.source, style: const TextStyle(fontSize: 10)),
            const SizedBox(height: 4),
            Text(
              news.title,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(news.pubDate, style: const TextStyle(fontSize: 9)),
          ],
        ),
      ),
    );
  }
}
