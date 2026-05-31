import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class PrivacyScreen extends StatefulWidget {
  const PrivacyScreen({super.key});

  @override
  State<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends State<PrivacyScreen> {
  final List<_Section> _sections = [
    _Section(
      title: 'Informasi yang Kami Kumpulkan',
      content:
          'OceanLens mengumpulkan informasi yang Anda berikan secara langsung, seperti nama, alamat email, dan data akun saat mendaftar. Kami juga mengumpulkan data penggunaan aplikasi secara otomatis, termasuk riwayat pencarian, artikel yang dibaca, dan preferensi analisis sentimen.',
    ),
    _Section(
      title: 'Penggunaan Informasi',
      content:
          'Informasi yang kami kumpulkan digunakan untuk menyediakan, memelihara, dan meningkatkan layanan OceanLens. Data juga digunakan untuk mempersonalisasi pengalaman pengguna, mengirimkan notifikasi relevan, serta menganalisis tren penggunaan guna meningkatkan kualitas layanan.',
    ),
    _Section(
      title: 'Keamanan Data',
      content:
          'OceanLens menerapkan langkah-langkah keamanan teknis dan organisasi yang wajar untuk melindungi data pribadi Anda dari akses tidak sah, pengungkapan, perubahan, atau penghancuran. Namun, tidak ada metode transmisi data melalui internet yang sepenuhnya aman.',
    ),
    _Section(
      title: 'Berbagi Informasi dengan Pihak Ketiga',
      content:
          'OceanLens tidak menjual, memperdagangkan, atau menyewakan data pribadi pengguna kepada pihak ketiga. Kami dapat berbagi informasi dengan mitra terpercaya yang membantu operasional layanan, dengan kewajiban menjaga kerahasiaan data sesuai kebijakan ini.',
    ),
    _Section(
      title: 'Cookie dan Teknologi Pelacakan',
      content:
          'Kami menggunakan cookie dan teknologi serupa untuk meningkatkan pengalaman pengguna, menganalisis lalu lintas aplikasi, dan menyesuaikan konten. Anda dapat mengatur preferensi cookie melalui pengaturan perangkat atau browser Anda.',
    ),
    _Section(
      title: 'Hak Pengguna',
      content:
          'Anda memiliki hak untuk mengakses, memperbarui, atau menghapus data pribadi Anda yang tersimpan di OceanLens. Untuk menggunakan hak ini, silakan hubungi kami melalui email support@oceanlens.com atau melalui fitur pengaturan akun di dalam aplikasi.',
    ),
    _Section(
      title: 'Perubahan Kebijakan Privasi',
      content:
          'OceanLens dapat memperbarui Kebijakan Privasi ini dari waktu ke waktu. Perubahan signifikan akan diberitahukan melalui notifikasi aplikasi atau email. Penggunaan layanan setelah perubahan berlaku dianggap sebagai persetujuan terhadap kebijakan yang diperbarui.',
    ),
    _Section(
      title: 'Hubungi Kami',
      content:
          'Jika Anda memiliki pertanyaan atau kekhawatiran terkait Kebijakan Privasi ini, silakan hubungi kami melalui email: support@oceanlens.com atau melalui fitur bantuan di dalam aplikasi.',
    ),
  ];

  final Set<int> _expanded = {0};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const OceanLensLogo(),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              color: AppColors.white,
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.shield_outlined,
                        color: AppColors.primary, size: 28),
                  ),
                  const SizedBox(width: 14),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Privacy Policy',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      Text('Privacy Policy / OceanLens',
                          style:
                              TextStyle(fontSize: 12, color: AppColors.grey)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Intro card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.shield,
                              color: AppColors.primary, size: 22),
                        ),
                        const SizedBox(width: 10),
                        const Text('OceanLens',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Terakhir diperbarui: Juni 2026',
                      style: TextStyle(
                          fontSize: 12,
                          color: AppColors.grey,
                          fontStyle: FontStyle.italic),
                    ),
                    const SizedBox(height: 12),
                    const Text('Komitmen Privasi Kami',
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    const Text(
                      'Halo sobat OceanLens. Privasi Anda adalah prioritas kami. Kebijakan Privasi ini menjelaskan bagaimana OceanLens mengumpulkan, menggunakan, dan melindungi informasi pribadi Anda saat menggunakan layanan kami.',
                      style: TextStyle(fontSize: 13, height: 1.5),
                    ),
                    const SizedBox(height: 12),
                    const Text('Tentang Kebijakan Ini',
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    const Text(
                      'Kebijakan ini berlaku untuk semua pengguna aplikasi OceanLens dan mencakup data yang dikumpulkan melalui:',
                      style: TextStyle(fontSize: 13, height: 1.5),
                    ),
                    const SizedBox(height: 6),
                    ...[
                      '• Aplikasi mobile OceanLens',
                      '• Platform web OceanLens',
                      '• Layanan analisis sentimen',
                    ].map((e) => Padding(
                          padding: const EdgeInsets.only(left: 8, bottom: 2),
                          child: Text(e,
                              style: const TextStyle(fontSize: 13)),
                        )),
                    const SizedBox(height: 8),
                    const Text(
                      'Dengan menggunakan layanan OceanLens, Anda menyetujui pengumpulan dan penggunaan informasi sesuai dengan kebijakan ini.',
                      style: TextStyle(fontSize: 13, height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Accordion sections
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: List.generate(_sections.length, (i) {
                  final expanded = _expanded.contains(i);
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => setState(() {
                            if (expanded) {
                              _expanded.remove(i);
                            } else {
                              _expanded.add(i);
                            }
                          }),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 14),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(_sections[i].title,
                                      style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600)),
                                ),
                                Icon(
                                  expanded
                                      ? Icons.keyboard_arrow_up
                                      : Icons.keyboard_arrow_down,
                                  color: AppColors.grey,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (expanded)
                          Padding(
                            padding:
                                const EdgeInsets.fromLTRB(16, 0, 16, 14),
                            child: Text(
                              _sections[i].content,
                              style: const TextStyle(
                                  fontSize: 13,
                                  color: AppColors.darkGrey,
                                  height: 1.6),
                            ),
                          ),
                      ],
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 24),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      color: AppColors.darkGrey,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const OceanLensLogo(fontSize: 18),
          const SizedBox(height: 6),
          const Text('Connect with Us',
              style: TextStyle(color: AppColors.grey, fontSize: 12)),
          const SizedBox(height: 12),
          Row(
            children: [
              _socialIcon(Icons.facebook),
              _socialIcon(Icons.camera_alt_outlined),
              _socialIcon(Icons.alternate_email),
              _socialIcon(Icons.play_circle_outline),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: AppColors.grey),
          const SizedBox(height: 8),
          const Center(
            child: Text('~ Melihat Sentimen, Memahami Informasi ~',
                style: TextStyle(color: AppColors.grey, fontSize: 11)),
          ),
          const SizedBox(height: 12),
          Center(
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.play_arrow, color: AppColors.black, size: 18),
                  SizedBox(width: 6),
                  Text('Play Store',
                      style: TextStyle(
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 13)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text('© 2026 OceanLens | All Rights Reserved.',
                style: TextStyle(color: AppColors.grey, fontSize: 11)),
          ),
        ],
      ),
    );
  }

  Widget _socialIcon(IconData icon) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.grey.withOpacity(0.3),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppColors.white, size: 18),
    );
  }
}

class _Section {
  final String title;
  final String content;
  const _Section({required this.title, required this.content});
}
