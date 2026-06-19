import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/news.dart';
import 'auth_service.dart';

class BookmarkService {
  static final CollectionReference<Map<String, dynamic>> _bookmarks =
  FirebaseFirestore.instance.collection('bookmarks');

  static Stream<bool> isBookmarkedStream(News news) {
    final user = AuthService.currentUser;
    if (user == null) return Stream.value(false);

    return _bookmarkDoc(user.uid, news).snapshots().map((doc) => doc.exists);
  }

  static Future<void> toggleBookmark(News news) async {
    final user = AuthService.currentUser;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'User belum login',
      );
    }

    final doc = _bookmarkDoc(user.uid, news);
    final snapshot = await doc.get();

    if (snapshot.exists) {
      await doc.delete();
      return;
    }

    await doc.set({
      'user_id': user.uid,
      'title': news.title,
      'source': news.source,
      'link': _articleUrl(news),
      'url': news.url,
      'pubDate': news.pubDate,
      'image': news.image,
      'created_at': FieldValue.serverTimestamp(),
    });
  }

  static Stream<List<News>> userBookmarksStream() {
    final user = AuthService.currentUser;
    if (user == null) return Stream.value([]);

    return _bookmarks
        .where('user_id', isEqualTo: user.uid)
        .snapshots()
        .map((snapshot) {
      final docs = snapshot.docs.toList()
        ..sort((a, b) => _createdAtMillis(b).compareTo(_createdAtMillis(a)));

      return docs.map((doc) {
        final data = doc.data();
        final link = _firstFilledString([
          data['link'],
          data['url'],
        ]);

        return News(
          title: data['title']?.toString() ?? '',
          source: data['source']?.toString() ?? '',
          link: link,
          url: data['url']?.toString() ?? '',
          pubDate: data['pubDate']?.toString() ?? '',
          content: const [],
          image: data['image']?.toString() ?? '',
        );
      }).toList();
    });
  }

  static DocumentReference<Map<String, dynamic>> _bookmarkDoc(
      String userId,
      News news,
      ) {
    final key = '$userId:${_articleLink(news)}';
    final encodedKey = base64Url.encode(utf8.encode(key));
    return _bookmarks.doc(encodedKey);
  }

  static String _articleLink(News news) {
    final articleUrl = _articleUrl(news);
    if (articleUrl.isNotEmpty) return articleUrl;
    return news.title;
  }

  static String _articleUrl(News news) {
    if (news.link.isNotEmpty) return news.link;
    return news.url;
  }

  static String _firstFilledString(List<dynamic> values) {
    for (final value in values) {
      final text = value?.toString() ?? '';
      if (text.isNotEmpty) return text;
    }

    return '';
  }

  static int _createdAtMillis(QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    final value = doc.data()['created_at'];
    if (value is Timestamp) return value.millisecondsSinceEpoch;
    return 0;
  }
}
