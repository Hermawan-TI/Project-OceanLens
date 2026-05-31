import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../services/auth_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _showSettings = false;
  bool _darkMode = true;
  bool _breakingNews = true;
  String _userName = 'Memuat...';
  String _userEmail = 'memuat...';

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    try {
      final doc = await AuthService.getUserData();
      if (doc != null && doc.exists) {
        final data = doc.data();
        if (data != null) {
          if (mounted) {
            setState(() {
              _userName = data['name'] ?? 'Tidak ada nama';
              _userEmail = data['email'] ?? 'Tidak ada email';
            });
          }
          return;
        }
      }
    } catch (e) {
      debugPrint('Error loading user profile: $e');
    }

    final currentUser = AuthService.currentUser;
    if (mounted) {
      setState(() {
        _userName = currentUser?.displayName ?? 'Nama User';
        _userEmail = currentUser?.email ?? 'namauser@gmail.com';
      });
    }
  }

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
            // Title + toggle
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _showSettings ? 'Pengaturan' : 'Profil',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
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
    return GestureDetector(
      onTap: () => setState(() => _showSettings = label == 'Pengaturan'),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _buildProfile() {
    return Column(
      children: [
        // Profile card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(16)),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: AppColors.lightGrey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.person, size: 40, color: AppColors.grey),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.positive,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('Edit', style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(_userName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(_userEmail, style: const TextStyle(color: AppColors.grey, fontSize: 13)),
              ),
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
        // Preferensi Baca
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Preferensi Baca', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ['Politik', 'Ekonomi', 'Sains', 'Politik', 'Ekonomi'].map((t) =>
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.lightGrey),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(t, style: const TextStyle(fontSize: 12)),
                    )
                ).toList()
                  ..add(Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.lightGrey),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text('+ Tambah', style: TextStyle(fontSize: 12)),
                  )),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Artikel Tersimpan
        const Align(
          alignment: Alignment.centerLeft,
          child: Text('Artikel Tersimpan', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 8),
        ...List.generate(3, (i) => Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Startup Teknologi Lokal berhasil Rai...', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                    Text('CNN Indonesia · Kemarin', style: TextStyle(color: AppColors.grey, fontSize: 11)),
                  ],
                ),
              ),
              Icon(Icons.bookmark, color: AppColors.grey, size: 18),
            ],
          ),
        )),
      ],
    );
  }

  Widget _statItem(IconData icon, String value, String label, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 22),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: TextStyle(color: AppColors.grey, fontSize: 11)),
      ],
    );
  }

  Widget _buildSettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Notifikasi', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        _settingToggle('Berita Breaking News', _breakingNews, (v) => setState(() => _breakingNews = v)),
        const SizedBox(height: 12),
        // About card
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.lightBlue, width: 2),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(color: AppColors.lightGrey, shape: BoxShape.circle),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Tentang OceanLens', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  Text('OceanLens', style: TextStyle(color: AppColors.grey, fontSize: 12)),
                  Text('Versi 2.4.1 · Build 2026', style: TextStyle(color: AppColors.grey, fontSize: 12)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text('Tampilan', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12)),
          child: Column(
            children: [
              _settingToggle('Dark Mode', _darkMode, (v) => setState(() => _darkMode = v)),
              const Divider(height: 1),
              _settingToggle('Bahasa', false, null),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text('Tentang OceanLens', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12)),
          child: Column(
            children: [
              _settingItem('Kebijakan Privasi', Icons.lock),
              const Divider(height: 1),
              _settingItem('Syarat Ketentuan', Icons.description),
              const Divider(height: 1),
              _settingItem('Keluar', Icons.logout, onTap: () async {
                await AuthService.logout();
                if (!mounted) return;
                Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
              }),
            ],
          ),
        ),
      ],
    );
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

  Widget _settingItem(String label, IconData icon, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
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
