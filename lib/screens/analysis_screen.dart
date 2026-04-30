import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class AnalysisScreen extends StatefulWidget {
  const AnalysisScreen({super.key});

  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen> {
  int _selectedSource = 0;
  final List<String> _sources = ['Semua', 'CNN', 'Tempo', 'Kompas'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: const OceanLensLogo(),
        actions: [IconButton(icon: const Icon(Icons.menu), onPressed: () {})],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Analisis Framing', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text('Pemrosesan Bahasa alami real-time', style: TextStyle(color: AppColors.grey, fontSize: 13)),
            const SizedBox(height: 16),
            // AI Engine card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.teal,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.teal[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'OceanLens AI Engine',
                        style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      Text(
                        'Menganalisis 100 artikel - 2 mnt lalu',
                        style: TextStyle(color: AppColors.white.withOpacity(0.8), fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Overall sentiment card
            _sentimentOverallCard(),
            const SizedBox(height: 16),
            // Per source card
            _sentimentPerSourceCard(),
          ],
        ),
      ),
    );
  }

  Widget _sentimentOverallCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Sentimen Keseluruhan Media', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          Text('Berdasarkan 100 artikel minggu ini', style: TextStyle(color: AppColors.grey, fontSize: 12)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _sentimentCircle('50%', AppColors.positive, 'Positif\n50%'),
              _sentimentCircle('25%', AppColors.neutral, 'Netral\n25%'),
              _sentimentCircle('15%', AppColors.negative, 'Negatif\n15%'),
            ],
          ),
          const SizedBox(height: 16),
          const SentimentBar(positive: 0.5, neutral: 0.25, negative: 0.15, height: 10),
        ],
      ),
    );
  }

  Widget _sentimentCircle(String value, Color color, String label) {
    return Column(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: Center(
            child: Text(
              value,
              style: const TextStyle(color: AppColors.white, fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: AppColors.grey)),
      ],
    );
  }

  Widget _sentimentPerSourceCard() {
    final data = [
      {'name': 'Kompas', 'pos': 0.5, 'neu': 0.25, 'neg': 0.15},
      {'name': 'Tempo', 'pos': 0.42, 'neu': 0.31, 'neg': 0.27},
      {'name': 'CNN', 'pos': 0.51, 'neu': 0.29, 'neg': 0.20},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Sentimen Keseluruhan Media', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          Text('Berdasarkan 100 artikel minggu ini', style: TextStyle(color: AppColors.grey, fontSize: 12)),
          const SizedBox(height: 12),
          // Source tabs
          Row(
            children: List.generate(_sources.length, (i) {
              final selected = i == _selectedSource;
              return GestureDetector(
                onTap: () => setState(() => _selectedSource = i),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.teal : AppColors.background,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _sources[i],
                    style: TextStyle(
                      color: selected ? AppColors.white : AppColors.black,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 16),
          ...data.map((d) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(d['name'] as String, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                const SizedBox(height: 4),
                SentimentBar(
                  positive: d['pos'] as double,
                  neutral: d['neu'] as double,
                  negative: d['neg'] as double,
                  height: 10,
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${((d['pos'] as double) * 100).round()}%', style: TextStyle(fontSize: 11, color: AppColors.grey)),
                    Text('${((d['neu'] as double) * 100).round()}%', style: TextStyle(fontSize: 11, color: AppColors.grey)),
                    Text('${((d['neg'] as double) * 100).round()}%', style: TextStyle(fontSize: 11, color: AppColors.grey)),
                  ],
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
