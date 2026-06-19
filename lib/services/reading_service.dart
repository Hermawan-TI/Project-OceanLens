import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/news.dart';
import 'auth_service.dart';

class ReadingService {
  static final CollectionReference<Map<String, dynamic>> _reads =
  FirebaseFirestore.instance.collection('reading_history');

  static Future<void> markAsRead(News news) async {
    final user = AuthService.currentUser;
    if (user == null) return;

    final doc = _readDoc(user.uid, news);

    await doc.set({
      'user_id': user.uid,
      'title': news.title,
      'source': news.source,
      'link': _articleLink(news),
      'url': news.url,
      'pubDate': news.pubDate,
      'image': news.image,
      'last_read_at': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  static Stream<int> readCountStream() {
    final user = AuthService.currentUser;
    if (user == null) return Stream.value(0);

    return _reads
        .where('user_id', isEqualTo: user.uid)
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }

  static DocumentReference<Map<String, dynamic>> _readDoc(
      String userId,
      News news,
      ) {
    final key = '$userId:${_articleLink(news)}';
    final encodedKey = base64Url.encode(utf8.encode(key));
    return _reads.doc(encodedKey);
  }

  static String _articleLink(News news) {
    if (news.link.isNotEmpty) return news.link;
    if (news.url.isNotEmpty) return news.url;
    return news.title;
  }
}
