import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class TermsScreen extends StatefulWidget {
  const TermsScreen({super.key});

  @override
  State<TermsScreen> createState() => _TermsScreenState();
}

class _TermsScreenState extends State<TermsScreen> {
  final List<_Section> _sections = [
    _Section(
      title: 'Penerimaan Ketentuan',
      content:
          'Dengan menggunakan OceanLens, pengguna dianggap telah membaca, memahami, dan menyetujui seluruh ketentuan layanan yang berlaku. Pengguna juga setuju untuk menggunakan layanan secara bertanggung jawab dan sesuai dengan hukum yang berlaku.',
    ),
    _Section(
      title: 'Penggunaan Layanan',
      content:
          'OceanLens menyediakan layanan analisis sentimen berita dan artikel digital. Pengguna dilarang menggunakan layanan untuk tujuan ilegal, menyebarkan informasi palsu, atau melakukan tindakan yang merugikan pihak lain. OceanLens berhak menangguhkan akun yang melanggar ketentuan ini.',
    ),
    _Section(
      title: 'Akurasi Hasil Analisis',
      content:
          'Hasil analisis sentimen yang disediakan OceanLens bersifat informatif dan tidak menjamin keakuratan 100%. Analisis dihasilkan oleh sistem kecerdasan buatan (AI) dan dapat mengandung kesalahan. Pengguna disarankan untuk tidak menjadikan hasil analisis sebagai satu-satunya dasar pengambilan keputusan.',
    ),
    _Section(
      title: 'Hak Kekayaan Intelektual',
      content:
          'Seluruh konten, desain, logo, dan teknologi yang terdapat dalam OceanLens merupakan hak milik OceanLens dan dilindungi oleh hukum hak kekayaan intelektual. Pengguna tidak diperkenankan menyalin, mendistribusikan, atau memodifikasi konten tanpa izin tertulis dari OceanLens.',
    ),
    _Section(
      title: 'Perubahan Ketentuan',
      content:
          'OceanLens berhak mengubah ketentuan layanan ini sewaktu-waktu. Perubahan akan diberitahukan melalui aplikasi atau email terdaftar. Penggunaan layanan setelah perubahan dianggap sebagai persetujuan terhadap ketentuan yang baru.',
    ),
    _Section(
      title: 'Hubungi Kami',
      content:
          'Jika Anda memiliki pertanyaan terkait Syarat dan Ketentuan ini, silakan hubungi kami melalui email: support@oceanlens.com atau melalui fitur bantuan di dalam aplikasi.',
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.description_outlined,
                            color: AppColors.primary, size: 28),
                      ),
                      const SizedBox(width: 14),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Terms and conditions',
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold)),
                          Text('Terms and conditions / OceanLens',
                              style: TextStyle(
                                  fontSize: 12, color: AppColors.grey)),
                        ],
                      ),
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
                          child: const Icon(Icons.description,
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
                    const Text('Salam dari OceanLens!',
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    const Text(
                      'Halo sobat OceanLens. Dengan mengakses dan menggunakan aplikasi ini, Anda menyetujui seluruh ketentuan yang tercantum dalam halaman Ketentuan Layanan ini. Jika Anda tidak menyetujui ketentuan yang berlaku, harap tidak menggunakan layanan OceanLens.',
                      style: TextStyle(fontSize: 13, height: 1.5),
                    ),
                    const SizedBox(height: 12),
                    const Text('Tentang OceanLens',
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    const Text(
                      'OceanLens adalah aplikasi berbasis web yang menyediakan layanan analisis sentimen terhadap berita dan artikel digital. Sistem menggunakan teknologi kecerdasan buatan (AI) untuk mengklasifikasikan sentimen suatu berita ke dalam kategori:',
                      style: TextStyle(fontSize: 13, height: 1.5),
                    ),
                    const SizedBox(height: 6),
                    ...[
                      '• Positif',
                      '• Negatif',
                      '• Netral',
                    ].map((e) => Padding(
                          padding: const EdgeInsets.only(left: 8, bottom: 2),
                          child: Text(e,
                              style: const TextStyle(fontSize: 13)),
                        )),
                    const SizedBox(height: 8),
                    const Text(
                      'Hasil analisis yang diberikan bertujuan sebagai informasi dan referensi bagi pengguna dalam memahami kecenderungan sentimen suatu konten berita.',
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
                                Text(_sections[i].title,
                                    style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600)),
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
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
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
