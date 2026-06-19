import 'package:flutter/material.dart';

import '../models/analysis_model.dart';
import '../models/topic_model.dart';
import '../services/analysis_service.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class AnalysisScreen extends StatefulWidget {
  const AnalysisScreen({super.key});

  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen> {
  late final Future<AnalysisSummary> _summaryFuture;

  @override
  void initState() {
    super.initState();
    _summaryFuture = AnalysisService.getSummary();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: const OceanLensLogo(),
      ),
      body: FutureBuilder<AnalysisSummary>(
        future: _summaryFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Gagal memuat analisis'));
          }

          final summary = snapshot.data;

          if (summary == null || summary.totalTopics == 0) {
            return const Center(child: Text('Belum ada data analisis'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Analisis Framing',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Berbasis cluster topik dan sentimen pemberitaan',
                  style: TextStyle(color: AppColors.grey, fontSize: 13),
                ),
                const SizedBox(height: 16),
                _engineCard(summary),
                const SizedBox(height: 16),
                _statsRow(summary),
                const SizedBox(height: 16),
                _overallSentimentCard(summary),
                const SizedBox(height: 16),
                _sourceSentimentCard(summary.sourceSentiments),
                const SizedBox(height: 16),
                _topTopicsCard(summary.topTopics),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _engineCard(AnalysisSummary summary) {
    return Container(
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
            child: Icon(Icons.auto_graph, color: AppColors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'OceanLens AI Engine',
                  style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                Text(
                  'Menganalisis ${summary.analyzedTexts} judul dari ${summary.totalTopics} cluster',
                  style: TextStyle(color: AppColors.white.withOpacity(0.8), fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statsRow(AnalysisSummary summary) {
    return Row(
      children: [
        _statCard(Icons.layers, '${summary.totalTopics}', 'Cluster'),
        const SizedBox(width: 10),
        _statCard(Icons.menu_book, '${summary.totalArticles}', 'Artikel', iconColor: Colors.indigo),
        const SizedBox(width: 10),
        _statCard(Icons.source, '${summary.totalSources}', 'Media', iconColor: Colors.red),
      ],
    );
  }

  Widget _statCard(IconData icon, String value, String label, {Color? iconColor}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: iconColor ?? AppColors.darkGrey, size: 22),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(label, style: TextStyle(fontSize: 10, color: AppColors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _overallSentimentCard(AnalysisSummary summary) {
    final sentiment = summary.overallSentiment;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sentimen Keseluruhan',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          Text(
            'Berdasarkan judul artikel di cluster topik',
            style: TextStyle(color: AppColors.grey, fontSize: 12),
          ),
          const SizedBox(height: 16),
          if (sentiment == null)
            Text('Sentimen belum tersedia', style: TextStyle(color: AppColors.grey))
          else ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _sentimentCircle(
                  '${(sentiment.positive * 100).round()}%',
                  AppColors.positive,
                  'Positif',
                ),
                _sentimentCircle(
                  '${(sentiment.negative * 100).round()}%',
                  AppColors.negative,
                  'Negatif',
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              sentiment.sentiment,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: _sentimentColor(sentiment.sentiment),
              ),
            ),
            const SizedBox(height: 8),
            _positiveNegativeBar(
              positive: sentiment.positive,
              negative: sentiment.negative,
              height: 10,
            ),
          ],
        ],
      ),
    );
  }

  Widget _sentimentCircle(String value, Color color, String label) {
    return Column(
      children: [
        Container(
          width: 76,
          height: 76,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: Center(
            child: Text(
              value,
              style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: AppColors.grey)),
      ],
    );
  }

  Widget _sourceSentimentCard(List<SourceSentimentSummary> sources) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sentimen Per Media',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          Text(
            'Diambil dari sumber media paling aktif',
            style: TextStyle(color: AppColors.grey, fontSize: 12),
          ),
          const SizedBox(height: 14),
          if (sources.isEmpty)
            Text('Belum ada data media', style: TextStyle(color: AppColors.grey))
          else
            ...sources.map((source) => _sourceSentimentItem(source)),
        ],
      ),
    );
  }

  Widget _sourceSentimentItem(SourceSentimentSummary source) {
    final sentiment = source.sentiment;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(source.source, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              Text('${source.articleCount} artikel', style: TextStyle(fontSize: 11, color: AppColors.grey)),
            ],
          ),
          const SizedBox(height: 6),
          if (sentiment == null)
            Text('Sentimen belum tersedia', style: TextStyle(fontSize: 11, color: AppColors.grey))
          else ...[
            _positiveNegativeBar(
              positive: sentiment.positive,
              negative: sentiment.negative,
              height: 10,
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Positif ${(sentiment.positive * 100).round()}%', style: TextStyle(fontSize: 11, color: AppColors.grey)),
                Text('Negatif ${(sentiment.negative * 100).round()}%', style: TextStyle(fontSize: 11, color: AppColors.grey)),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _topTopicsCard(List<TopicModel> topics) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Cluster Paling Dominan',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          Text(
            'Diurutkan berdasarkan jumlah artikel',
            style: TextStyle(color: AppColors.grey, fontSize: 12),
          ),
          const SizedBox(height: 12),
          ...topics.map((topic) => _topicItem(topic)),
        ],
      ),
    );
  }

  Widget _topicItem(TopicModel topic) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.bubble_chart_outlined, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  topic.label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                ),
                Text(
                  '${topic.articleCount} artikel · ${topic.mediaCount} media',
                  style: TextStyle(fontSize: 11, color: AppColors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _positiveNegativeBar({
    required double positive,
    required double negative,
    required double height,
  }) {
    final total = positive + negative;
    final positiveRatio = total <= 0 ? 0.5 : positive / total;

    return LayoutBuilder(
      builder: (context, constraints) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(height / 2),
          child: Row(
            children: [
              Container(
                width: constraints.maxWidth * positiveRatio,
                height: height,
                color: AppColors.positive,
              ),
              Container(
                width: constraints.maxWidth * (1 - positiveRatio),
                height: height,
                color: AppColors.negative,
              ),
            ],
          ),
        );
      },
    );
  }

  Color _sentimentColor(String sentiment) {
    final value = sentiment.toUpperCase();

    if (value.contains('POSITIF')) return AppColors.positive;
    if (value.contains('NEGATIF')) return AppColors.negative;
    return AppColors.grey;
  }
}
