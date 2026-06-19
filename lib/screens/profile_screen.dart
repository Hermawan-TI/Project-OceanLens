import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/bookmark_button.dart';
import '../widgets/common_widgets.dart';
import '../services/auth_service.dart';
import '../services/bookmark_service.dart';
import '../services/reading_service.dart';
import '../services/theme_service.dart';
import '../models/news.dart';
import 'article_detail_screen.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _showSettings = false;
  bool _breakingNews = true;
  String _userName = 'Memuat...';
  String _userEmail = 'memuat...';
  String? _photoURL;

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
              _photoURL = (data['photoURL'] as String?)?.isNotEmpty == true
                  ? data['photoURL'] as String
                  : AuthService.photoURL;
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
        _photoURL = currentUser?.photoURL;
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
                      image: (_photoURL != null && _photoURL!.isNotEmpty)
                          ? DecorationImage(
                        image: NetworkImage(_photoURL!),
                        fit: BoxFit.cover,
                      )
                          : null,
                    ),
                    child: (_photoURL != null && _photoURL!.isNotEmpty)
                        ? null
                        : Icon(Icons.person, size: 40, color: AppColors.grey),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () async {
                      final updated = await Navigator.push<bool>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditProfileScreen(
                            initialName: _userName,
                            email: _userEmail,
                          ),
                        ),
                      );

                      if (updated == true) {
                        _loadUserProfile();
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.positive,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text('Edit', style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold)),
                    ),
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
                child: Text(_userEmail, style: TextStyle(color: AppColors.grey, fontSize: 13)),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _readStatItem(),
                  _bookmarkStatItem(),
                ],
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
        StreamBuilder<List<News>>(
          stream: BookmarkService.userBookmarksStream(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Center(child: CircularProgressIndicator()),
              );
            }

            final bookmarks = snapshot.data ?? [];

            if (bookmarks.isEmpty) {
              return Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Belum ada artikel tersimpan',
                  style: TextStyle(color: AppColors.grey, fontSize: 13),
                ),
              );
            }

            return Column(
              children: bookmarks
                  .map((news) => _savedArticleItem(news))
                  .toList(),
            );
          },
        ),
      ],
    );
  }

  Widget _savedArticleItem(News news) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ArticleDetailScreen(news: news)),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.18),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.article_outlined, size: 24),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    news.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${news.source} · ${news.pubDate}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: AppColors.grey, fontSize: 11),
                  ),
                ],
              ),
            ),
            BookmarkButton(news: news),
          ],
        ),
      ),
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

  Widget _readStatItem() {
    return StreamBuilder<int>(
      stream: ReadingService.readCountStream(),
      builder: (context, snapshot) {
        final count = snapshot.data ?? 0;
        return _statItem(Icons.menu_book, '$count', 'Dibaca', Colors.green);
      },
    );
  }

  Widget _bookmarkStatItem() {
    return StreamBuilder<List<News>>(
      stream: BookmarkService.userBookmarksStream(),
      builder: (context, snapshot) {
        final count = snapshot.data?.length ?? 0;
        return _statItem(Icons.bookmark, '$count', 'Disimpan', Colors.blue);
      },
    );
  }

  Widget _buildSettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
              ClipOval(
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Tentang OceanLens', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  Text('OceanLens', style: TextStyle(color: AppColors.grey, fontSize: 12)),
                  Text('Versi 1.0.5 · Build 2026', style: TextStyle(color: AppColors.grey, fontSize: 12)),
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
          child: _settingToggle(
            'Dark Mode',
            ThemeController.isDark.value,
                (v) => ThemeController.setDark(v),
          ),
        ),
        const SizedBox(height: 16),
        const Text('Tentang OceanLens', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12)),
          child: Column(
            children: [
              _settingItem('Kebijakan Privasi', Icons.lock, onTap: () {
                Navigator.pushNamed(context, '/privacy');
              }),
              const Divider(height: 1),
              _settingItem('Syarat Ketentuan', Icons.description, onTap: () {
                Navigator.pushNamed(context, '/terms');
              }),
              const Divider(height: 1),
              _settingItem('Tim Pengembang', Icons.groups, onTap: _showTeamDialog),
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

  void _showTeamDialog() {
    const team = [
      'Raja Aizin Nofrizivaldy',
      'Tommy Susanto',
      'Hermawan',
      'Aurel Jihan Fahristy',
      'Sabriyah',
    ];

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.groups, color: AppColors.primary, size: 22),
            const SizedBox(width: 8),
            const Text('Tim Pengembang', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final name in team)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Icon(Icons.person, size: 18, color: AppColors.primary),
                    const SizedBox(width: 10),
                    Expanded(child: Text(name, style: const TextStyle(fontSize: 14))),
                  ],
                ),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Tutup', style: TextStyle(color: AppColors.primary)),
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
