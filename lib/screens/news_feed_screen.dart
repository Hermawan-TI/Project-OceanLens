import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bgColor,
      appBar: AppBar(
        backgroundColor: context.appBarColor,
        elevation: 0,
        title: const OceanLensLogo(),
        actions: [IconButton(icon: const Icon(Icons.menu), onPressed: () {})],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: context.appBarColor,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Umpan Berita', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: context.textColor)),
                Text('6 Artikel dari 12 Sumber Media', style: const TextStyle(color: AppColors.grey, fontSize: 13)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: context.bgColor,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: context.borderColor),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: AppColors.grey, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          style: TextStyle(color: context.textColor),
                          decoration: const InputDecoration(
                            hintText: 'Cari berita, topik atau Sumber Disini ....',
                            hintStyle: TextStyle(color: AppColors.grey, fontSize: 12),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(vertical: 10),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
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
                            child: Text(_categories[i],
                                style: TextStyle(
                                    color: selected ? AppColors.black : AppColors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500)),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, color: AppColors.white, size: 14),
              ],
            ),
          ),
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
                      color: selected ? context.textColor : context.cardColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: context.borderColor),
                    ),
                    child: Text(_sentiments[i],
                        style: TextStyle(
                            color: selected ? context.bgColor : context.textColor,
                            fontSize: 12)),
                  ),
                );
              }),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.72,
              ),
              itemCount: 6,
              itemBuilder: (context, index) => _newsCard(context, index),
            ),
          ),
        ],
      ),
    );
  }

  Widget _newsCard(BuildContext context, int index) {
    final sentimentColors = [AppColors.positive, AppColors.positive, AppColors.neutral];
    final color = sentimentColors[index % 3];
    return Container(
      decoration: BoxDecoration(color: context.cardColor, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              const CheckeredImage(height: 90, borderRadius: 12),
              Positioned(
                top: 6, left: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: context.cardColor.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: context.borderColor),
                  ),
                  child: Text('Ekonomi', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: context.textColor)),
                ),
              ),
              Positioned(
                top: 6, right: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color: context.cardColor.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('12K', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: context.textColor)),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(radius: 7, backgroundColor: AppColors.primary),
                    const SizedBox(width: 4),
                    Text('Kompas', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: context.textColor)),
                  ],
                ),
                const SizedBox(height: 4),
                Text('Harga Beras Premium Naik 12% Jelang Bulan Ramadan',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: context.textColor),
                    maxLines: 3, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 3),
                const Text('Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
                    style: TextStyle(fontSize: 9, color: AppColors.grey),
                    maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 6),
                Container(height: 4, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 4, runSpacing: 4,
                  children: ['#HargaBeras', '#BerasPremium', '#Pangan'].map((tag) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: context.cardVariant,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: context.borderColor),
                    ),
                    child: Text(tag, style: TextStyle(fontSize: 8, color: context.textColor)),
                  )).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
