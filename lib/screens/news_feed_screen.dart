import 'package:flutter/material.dart';
import 'package:project_oceanlens/services/service.dart';
import 'package:project_oceanlens/models/news.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'article_detail_screen.dart';

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  int _selectedCategory = 0;
  int _selectedSentiment = 0;

  final List<String> _categories = ['Semua', 'Politik', 'Ekonomi', 'Teknologi'];
  final List<String> _sentiments = ['Semua', 'Positif', 'Negatif', 'Netral'];

  // tes API
  List<dynamic> _news = [];
  bool _loading = false;
  String _query = "jokowi";

  @override
  void initState() {
    super.initState();
    _loadNews();
  }

  Future<void> _loadNews() async {
    setState(() => _loading = true);

    try {
      final data = await ApiService.searchNews(_query);

      setState(() {
        _news = data;
      });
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
        title: const OceanLensLogo(),
        actions: [
          IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: AppColors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Umpan Berita', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text('6 Artikel dari 4 Sumber Media', style: TextStyle(color: AppColors.grey, fontSize: 13)),
                const SizedBox(height: 12),
                // Search bar
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: AppColors.lightGrey),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: AppColors.grey, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          onSubmitted: (value){
                            _query = value;
                            _loadNews();
                          },
                          decoration: InputDecoration(
                            hintText: 'Cari berita, topik atau Sumber Disini ....',
                            hintStyle: TextStyle(color: AppColors.grey, fontSize: 12),
                            border: InputBorder.none,
                            //isDense: true,
                            contentPadding: const EdgeInsets.symmetric(vertical: 10),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Category tabs
          Container(
            color: AppColors.darkGrey,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            child: Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(_categories.length, (i) {
                        final selected = i == _selectedCategory;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedCategory = i),
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: selected ? AppColors.white : Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: selected ? AppColors.white : Colors.grey),
                            ),
                            child: Text(
                              _categories[i],
                              style: TextStyle(
                                color: selected ? AppColors.black : AppColors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: AppColors.white, size: 14),
              ],
            ),
          ),
          // Sentiment filter
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: List.generate(_sentiments.length, (i) {
                final selected = i == _selectedSentiment;
                return GestureDetector(
                  onTap: () => setState(() => _selectedSentiment = i),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: selected ? AppColors.black : AppColors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.lightGrey),
                    ),
                    child: Text(
                      _sentiments[i],
                      style: TextStyle(
                        color: selected ? AppColors.white : AppColors.black,
                        fontSize: 12,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          // News grid
          Expanded(
            child: GridView.builder(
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

  // Widget _newsCard(int index) {
  //   final sentimentColors = [AppColors.positive, AppColors.positive, AppColors.neutral];
  //   final color = sentimentColors[index % 3];
  //   return Container(
  //     decoration: BoxDecoration(
  //       color: AppColors.white,
  //       borderRadius: BorderRadius.circular(12),
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Stack(
  //           children: [
  //             const CheckeredImage(height: 90, borderRadius: 12),
  //             Positioned(
  //               top: 6,
  //               left: 6,
  //               child: Container(
  //                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
  //                 decoration: BoxDecoration(
  //                   color: AppColors.white.withOpacity(0.9),
  //                   borderRadius: BorderRadius.circular(20),
  //                   border: Border.all(color: AppColors.lightGrey),
  //                 ),
  //                 child: const Text('Ekonomi', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600)),
  //               ),
  //             ),
  //             Positioned(
  //               top: 6,
  //               right: 6,
  //               child: Container(
  //                 padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
  //                 decoration: BoxDecoration(
  //                   color: AppColors.white.withOpacity(0.9),
  //                   borderRadius: BorderRadius.circular(20),
  //                 ),
  //                 child: const Text('12K', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600)),
  //               ),
  //             ),
  //           ],
  //         ),
  //         Padding(
  //           padding: const EdgeInsets.all(8),
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Row(
  //                 children: [
  //                   CircleAvatar(radius: 7, backgroundColor: AppColors.primary),
  //                   const SizedBox(width: 4),
  //                   const Text('Kompas', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500)),
  //                 ],
  //               ),
  //               const SizedBox(height: 4),
  //               const Text(
  //                 'Harga Beras Premium Tidak Jadi Naik 12% Jelang Bulan Ramadan',
  //                 style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
  //                 maxLines: 3,
  //                 overflow: TextOverflow.ellipsis,
  //               ),
  //               const SizedBox(height: 3),
  //               Text(
  //                 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
  //                 style: TextStyle(fontSize: 9, color: AppColors.grey),
  //                 maxLines: 2,
  //                 overflow: TextOverflow.ellipsis,
  //               ),
  //               const SizedBox(height: 6),
  //               Container(height: 4, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
  //               const SizedBox(height: 6),
  //               Wrap(
  //                 spacing: 4,
  //                 runSpacing: 4,
  //                 children: ['#HargaBeras', '#BerasPremium', '#Pangan'].map((tag) => Container(
  //                   padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
  //                   decoration: BoxDecoration(
  //                     color: AppColors.background,
  //                     borderRadius: BorderRadius.circular(10),
  //                     border: Border.all(color: AppColors.lightGrey),
  //                   ),
  //                   child: Text(tag, style: const TextStyle(fontSize: 8)),
  //                 )).toList(),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _newsCard(News news) {

    return GestureDetector(

      onTap: () async {

        try {

          News detailNews = news;

          if (news.source.toLowerCase().contains("tempo")) {
            detailNews = await ApiService.scrapingTempo(
              news.url,
            );
          }else if (news.source.toLowerCase().contains("detik")){
            detailNews = await ApiService.scrapingDetik(
              news,
            );
          }else if (news.source.toLowerCase().contains("tribunnews")){
            detailNews = await ApiService.scrapingTribun(
              news.url,
            );
          }else if (news.source.toLowerCase().contains("kompas")) {
            detailNews = await ApiService.scrapingKompas(
              news.url,
            );
          }
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ArticleDetailScreen(
                news: detailNews,
              ),
            ),
          );

        } catch (e) {

          print(e);

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                "Gagal memuat detail berita",
              ),
            ),
          );
        }
      },

      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),

        child: Padding(
          padding: const EdgeInsets.all(8),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Text(
                news.source,
                style: const TextStyle(fontSize: 10),
              ),

              const SizedBox(height: 4),

              Text(
                news.title,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                news.pubDate,
                style: const TextStyle(fontSize: 9),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
