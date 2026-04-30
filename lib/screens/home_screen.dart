import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
              icon: const Icon(Icons.search, color: AppColors.black, size: 20),
              onPressed: () {},
            ),
          ),
          Container(
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            child: IconButton(
              icon: const Icon(Icons.notifications_outlined, color: AppColors.black, size: 20),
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
            // Featured article
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      const CheckeredImage(height: 160, borderRadius: 16),
                      Positioned(
                        top: 10,
                        right: 10,
                        child: Row(
                          children: [
                            TagChip(label: 'Politik', bgColor: const Color(0xFFD4A017), textColor: AppColors.white),
                            const SizedBox(width: 4),
                            TagChip(label: 'Positif', bgColor: const Color(0xFF8B7355), textColor: AppColors.white),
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
                        const Text(
                          'Pemerintah Luncurkan\nProgram Ketahanan Pangan Nasional 2026',
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            CircleAvatar(radius: 10, backgroundColor: AppColors.primary),
                            const SizedBox(width: 6),
                            Text('Kompas', style: TextStyle(fontSize: 12, color: AppColors.grey)),
                            Text(' · 2 menit lalu', style: TextStyle(fontSize: 12, color: AppColors.grey)),
                            const Spacer(),
                            Icon(Icons.bookmark_border, size: 20, color: AppColors.grey),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(3, (i) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            width: i == 0 ? 16 : 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: i == 0 ? AppColors.black : AppColors.lightGrey,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          )),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Topik Terhangat
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Topik Terhangat', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                GestureDetector(
                  onTap: () {},
                  child: Row(
                    children: [
                      Text('Semua', style: TextStyle(color: AppColors.grey, fontSize: 13)),
                      Icon(Icons.arrow_forward, size: 14, color: AppColors.grey),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _topicCard('Ketahanan Pangan', '40 Artikel', Icons.local_fire_department, Colors.red),
                  _topicCard('Politik', '100 Artikel', Icons.local_fire_department, Colors.red),
                  _topicCard('Ekonomi', '40 Artikel', Icons.local_fire_department, Colors.red),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Terbaru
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
            const SizedBox(height: 10),
            _newsItem('CNN', '3 Jam lalu', 'Startup Teknologi Lokal Berhasil Raih Pendanaan', 'Negatif 95%', AppColors.negative),
            const SizedBox(height: 8),
            _newsItem('Detik', '3 Jam lalu', 'Timnas Indonesia Lolos ke Semifinal Piala Asia U-23', 'Positif 85%', AppColors.positive),
            const SizedBox(height: 8),
            _newsItem('Bola.net', '3 Jam lalu', 'Banjir Bandang Terjang Tiga Kabupaten di SulaTeng', 'Positif 95%', AppColors.positive),
          ],
        ),
      ),
    );
  }

  Widget _topicCard(String title, String count, IconData icon, Color iconColor) {
    return Container(
      width: 110,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 20),
          const Spacer(),
          CheckeredImage(height: 30, borderRadius: 4),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
          Text(count, style: TextStyle(fontSize: 10, color: AppColors.grey)),
        ],
      ),
    );
  }

  Widget _newsItem(String source, String time, String title, String sentiment, Color sentimentColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CheckeredImage(width: 70, height: 70, borderRadius: 8),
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
    );
  }
}
