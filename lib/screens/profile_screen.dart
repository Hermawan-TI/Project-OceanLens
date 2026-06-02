import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/theme_provider.dart';
import '../widgets/common_widgets.dart';
import 'privacy_screen.dart';
import 'terms_screen.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _showSettings = false;
  bool _breakingNews = true;

  bool get _darkMode => themeProvider.isDark;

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
            // Title + toggle
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_showSettings ? 'Pengaturan' : 'Profil',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: context.textColor)),
                Container(
                  decoration: BoxDecoration(color: context.cardColor, borderRadius: BorderRadius.circular(30)),
                  child: Row(
                    children: [
                      _tabBtn('Profil', !_showSettings),
                      _tabBtn('Pengaturan', _showSettings),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _showSettings ? _buildSettings() : _buildProfile(),
          ],
        ),
      ),
    );
  }

  Widget _tabBtn(String label, bool active) {
    return Builder(
      builder: (context) => GestureDetector(
        onTap: () => setState(() => _showSettings = label == 'Pengaturan'),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: active ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Text(label,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: active ? AppColors.black : context.textColor)),
        ),
      ),
    );
  }

  Widget _buildProfile() {
    return Builder(builder: (context) => Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: context.cardColor, borderRadius: BorderRadius.circular(16)),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 70, height: 70,
                    decoration: BoxDecoration(color: context.borderColor, borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.person, size: 40, color: AppColors.grey),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EditProfileScreen())),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(color: AppColors.positive, borderRadius: BorderRadius.circular(8)),
                      child: const Text('Edit', style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Align(alignment: Alignment.centerLeft,
                  child: Text('Nama User', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: context.textColor))),
              const Align(alignment: Alignment.centerLeft,
                  child: Text('namauser@gmail.com', style: TextStyle(color: AppColors.grey, fontSize: 13))),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _statItem(Icons.menu_book, '234', 'Dibaca', Colors.green),
                  _statItem(Icons.bookmark, '47', 'Disimpan', Colors.blue),
                  _statItem(Icons.layers, '12', 'Topik', Colors.red),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: context.cardColor, borderRadius: BorderRadius.circular(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Preferensi Baca', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: context.textColor)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8, runSpacing: 8,
                children: ['Politik', 'Ekonomi', 'Sains', 'Politik', 'Ekonomi'].map((t) =>
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      border: Border.all(color: context.borderColor),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(t, style: TextStyle(fontSize: 12, color: context.textColor)),
                  )
                ).toList()
                  ..add(Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(border: Border.all(color: context.borderColor), borderRadius: BorderRadius.circular(20)),
                    child: Text('+ Tambah', style: TextStyle(fontSize: 12, color: context.textColor)),
                  )),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Align(alignment: Alignment.centerLeft,
            child: Text('Artikel Tersimpan', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: context.textColor))),
        const SizedBox(height: 8),
        ...List.generate(3, (i) => Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: context.cardColor, borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              Container(
                width: 50, height: 50,
                decoration: BoxDecoration(color: Colors.green[100], borderRadius: BorderRadius.circular(8)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Startup Teknologi Lokal berhasil Rai...',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: context.textColor)),
                    const Text('CNN Indonesia · Kemarin', style: TextStyle(color: AppColors.grey, fontSize: 11)),
                  ],
                ),
              ),
              const Icon(Icons.bookmark, color: AppColors.grey, size: 18),
            ],
          ),
        )),
      ],
    ));
  }

  Widget _statItem(IconData icon, String value, String label, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 22),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: const TextStyle(color: AppColors.grey, fontSize: 11)),
      ],
    );
  }

  Widget _buildSettings() {
    return Builder(builder: (context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Notifikasi', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: context.textColor)),
        const SizedBox(height: 8),
        _settingToggle('Berita Breaking News', _breakingNews, (v) => setState(() => _breakingNews = v)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: context.cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.lightBlue, width: 2),
          ),
          child: Row(
            children: [
              Container(
                width: 48, height: 48,
                decoration: BoxDecoration(color: context.borderColor, shape: BoxShape.circle),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Tentang OceanLens', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: context.textColor)),
                  const Text('OceanLens', style: TextStyle(color: AppColors.grey, fontSize: 12)),
                  const Text('Versi 2.4.1 · Build 2026', style: TextStyle(color: AppColors.grey, fontSize: 12)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text('Tampilan', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: context.textColor)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(color: context.cardColor, borderRadius: BorderRadius.circular(12)),
          child: Column(
            children: [
              _settingToggle('Dark Mode', _darkMode, (v) {
                themeProvider.toggle(v);
                setState(() {});
              }),
              Divider(height: 1, color: context.borderColor),
              _settingToggle('Bahasa', false, null),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text('Tentang OceanLens', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: context.textColor)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(color: context.cardColor, borderRadius: BorderRadius.circular(12)),
          child: Column(
            children: [
              _settingItem('Kebijakan Privasi', Icons.lock),
              Divider(height: 1, color: context.borderColor),
              _settingItem('Syarat Ketentuan', Icons.description),
              Divider(height: 1, color: context.borderColor),
              _settingItem('Keluar', Icons.logout),
            ],
          ),
        ),
      ],
    ));
  }

  Widget _settingToggle(String label, bool value, Function(bool)? onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.positive,
          ),
        ],
      ),
    );
  }

  Widget _settingItem(String label, IconData icon) {
    return InkWell(
      onTap: () {
        if (label == 'Kebijakan Privasi') {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const PrivacyScreen()));
        } else if (label == 'Syarat Ketentuan') {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const TermsScreen()));
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 14)),
            Icon(icon, size: 20, color: AppColors.darkGrey),
          ],
        ),
      ),
    );
  }
}
