import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ArticleDetailScreen extends StatelessWidget {
  const ArticleDetailScreen({super.key});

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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header image
            Stack(
              children: [
                const CheckeredImage(height: 220, borderRadius: 0),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text('EKONOMI MARITIM', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Analisis Mendalam: Potensi Blue Economy Indonesia 2024',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  // Author row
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
                          child: const Icon(Icons.edit, size: 18),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Tim Redaksi OceanLens', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            Text('11 Oktober 2025 · 8 Menit baca', style: TextStyle(color: AppColors.grey, fontSize: 11)),
                          ],
                        ),
                        const Spacer(),
                        Icon(Icons.history, color: AppColors.grey),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  const CheckeredImage(height: 160),
                  const SizedBox(height: 16),
                  const Text(
                    'Indonesia sedang berada di persimpangan jalan krusial untuk memaksimalkan kekayaan maritimnya melalui pendekatan ekonomi biru yang berkelanjutan.',
                    style: TextStyle(fontSize: 14, height: 1.6),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Seiring meningkatnya kesadaran global akan perubahan iklim, sektor maritim Indonesia tidak lagi hanya dilihat sebagai jalur perdagangan, melainkan sebagai pusat inovasi karbon biru dan ketahanan pangan.',
                    style: TextStyle(fontSize: 14, height: 1.6),
                  ),
                  const SizedBox(height: 16),
                  // Quote block
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                      border: Border(left: BorderSide(color: AppColors.primary, width: 4)),
                    ),
                    child: const Text(
                      '"Transformasi ekonomi maritim bukan sekadar pilihan, melainkan keharusan bagi kedaulatan masa depan Indonesia."',
                      style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic, fontWeight: FontWeight.w600, height: 1.6),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Tantangan utama yang dihadapi saat ini adalah integrasi teknologi digital dalam pemantauan ekosistem pesisir. Nelayan tradisional memerlukan akses data real-time untuk menghindari overfishing, sementara industri skala besar dituntut untuk menerapkan praktik zero-waste di seluruh rantai pasokan mereka.',
                    style: TextStyle(fontSize: 14, height: 1.6),
                  ),
                  const SizedBox(height: 16),
                  const CheckeredImage(height: 140),
                  const SizedBox(height: 16),
                  const Text(
                    'Selain itu, pengembangan energi baru terbarukan berbasis laut, seperti energi arus laut dan panas laut (OTEC), mulai dilirik oleh investor mancanegara. Hal ini sejalan dengan ambisi Indonesia untuk mencapai Net Zero Emission.',
                    style: TextStyle(fontSize: 14, height: 1.6),
                  ),
                  const SizedBox(height: 16),
                  // Sentiment public
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('SENTIMEN PUBLIK', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Positif 50%', style: TextStyle(fontSize: 10, color: AppColors.grey)),
                            Text('Netral 35%', style: TextStyle(fontSize: 10, color: AppColors.grey)),
                            Text('Negatif 15%', style: TextStyle(fontSize: 10, color: AppColors.grey)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        const SentimentBar(positive: 0.5, neutral: 0.35, negative: 0.15, height: 8),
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
