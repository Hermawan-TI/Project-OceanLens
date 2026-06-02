import 'package:flutter/material.dart';
import 'dart:async';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class TopicScreen extends StatefulWidget {
  const TopicScreen({super.key});

  @override
  State<TopicScreen> createState() => _TopicScreenState();
}

class _TopicScreenState extends State<TopicScreen> {
  final Set<int> _expanded = {0};
  late DateTime _now;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String get _formattedDate {
    const days = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'];
    return '${days[_now.weekday - 1]}, ${_now.day} ${months[_now.month - 1]}';
  }

  String get _formattedTime {
    final h = _now.hour.toString().padLeft(2, '0');
    final m = _now.minute.toString().padLeft(2, '0');
    final s = _now.second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  final List<Map<String, dynamic>> _topics = [
    {
      'title': 'Ketahanan Pangan',
      'articles': '40 Artikel',
      'media': '4 Media',
      'keywords': ['beras', 'pangan', 'subsidi', 'panen', 'distribusi'],
      'sources': ['Detik', 'Kompas', 'CNN Indonesia'],
    },
    {
      'title': 'Politik',
      'articles': '90 Artikel',
      'media': '2 Media',
      'keywords': [],
      'sources': [],
    },
    {
      'title': 'Ekonomi',
      'articles': '90 Artikel',
      'media': '2 Media',
      'keywords': [],
      'sources': [],
    },
  ];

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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Kluster Topik', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: context.textColor)),
                    const Text('Dikelompokkan Otomatis Oleh AI', style: TextStyle(color: AppColors.grey, fontSize: 12)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(_formattedDate, style: TextStyle(color: AppColors.grey, fontSize: 11)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(_formattedTime, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Stats row
            Row(
              children: [
                _statCard(Icons.layers, '25', 'Total Topik'),
                const SizedBox(width: 10),
                _statCard(Icons.local_fire_department, '8', 'Trending', iconColor: Colors.red),
                const SizedBox(width: 10),
                _statCard(Icons.menu_book, '200', 'Artikel/Hari', iconColor: Colors.indigo),
              ],
            ),
            const SizedBox(height: 16),
            // Topic cards
            ...List.generate(_topics.length, (i) => _topicCard(i)),
          ],
        ),
      ),
    );
  }

  Widget _statCard(IconData icon, String value, String label, {Color iconColor = AppColors.darkGrey}) {
    return Expanded(
      child: Builder(builder: (context) => Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: context.cardColor, borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            Icon(icon, color: iconColor, size: 22),
            const SizedBox(height: 4),
            Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textColor)),
            Text(label, style: const TextStyle(fontSize: 10, color: AppColors.grey)),
          ],
        ),
      )),
    );
  }

  Widget _topicCard(int index) {
    final topic = _topics[index];
    final isExpanded = _expanded.contains(index);

    return Builder(builder: (context) => Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: context.cardColor, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              const CheckeredImage(height: 100, borderRadius: 16),
              Positioned(
                top: 10, left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: context.cardColor.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('HOT', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: context.textColor)),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(topic['title'], style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textColor)),
                        Text('${topic['articles']} · ${topic['media']}',
                            style: const TextStyle(color: AppColors.grey, fontSize: 12)),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => setState(() {
                        if (isExpanded) { _expanded.remove(index); }
                        else { _expanded.add(index); }
                      }),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          border: Border.all(color: context.borderColor),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                            size: 18, color: context.textColor),
                      ),
                    ),
                  ],
                ),
                if (isExpanded) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: context.isDark ? AppColorsDark.surfaceVariant : AppColors.lightBlue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('KATA KUNCI',
                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1, color: context.textColor)),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          children: (topic['keywords'] as List<String>)
                              .map((k) => Text(k, style: TextStyle(fontSize: 13, color: context.textColor)))
                              .toList(),
                        ),
                        const SizedBox(height: 10),
                        Text('SUMBER MEDIA',
                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1, color: context.textColor)),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          children: [
                            ...(topic['sources'] as List<String>).map((s) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(20)),
                              child: Text(s, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                            )),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(20)),
                              child: const Text('+', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Positif 50%', style: TextStyle(fontSize: 11, color: AppColors.grey)),
                    const Text('Netral 25%', style: TextStyle(fontSize: 11, color: AppColors.grey)),
                    const Text('Negatif 15%', style: TextStyle(fontSize: 11, color: AppColors.grey)),
                  ],
                ),
                const SizedBox(height: 4),
                const SentimentBar(positive: 0.5, neutral: 0.25, negative: 0.15, height: 8),
              ],
            ),
          ),
        ],
      ),
    ));
  }
}
