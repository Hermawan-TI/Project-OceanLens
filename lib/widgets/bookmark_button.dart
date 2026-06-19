import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../models/news.dart';
import '../services/bookmark_service.dart';
import '../theme/app_theme.dart';

class BookmarkButton extends StatelessWidget {
  final News news;
  final Color? color;

  const BookmarkButton({
    super.key,
    required this.news,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
      stream: BookmarkService.isBookmarkedStream(news),
      builder: (context, snapshot) {
        final isBookmarked = snapshot.data ?? false;

        return IconButton(
          icon: Icon(
            isBookmarked ? Icons.bookmark : Icons.bookmark_border,
            color: isBookmarked ? AppColors.primary : color ?? AppColors.grey,
          ),
          onPressed: () async {
            try {
              await BookmarkService.toggleBookmark(news);

              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isBookmarked
                        ? 'Bookmark dihapus'
                        : 'Artikel disimpan ke bookmark',
                  ),
                ),
              );
            } on FirebaseAuthException {
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Login terlebih dahulu untuk menyimpan artikel')),
              );
            } catch (e) {
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Gagal mengubah bookmark')),
              );
            }
          },
        );
      },
    );
  }
}
