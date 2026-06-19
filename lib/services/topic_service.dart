import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/topic_model.dart';

class TopicService {
  static Future<List<TopicModel>> getTopics() async {
    final orderedSnapshot = await FirebaseFirestore.instance
        .collection('cluster_topics_4')
        .orderBy('article_count', descending: true)
        .get();

    if (orderedSnapshot.docs.isNotEmpty) {
      return orderedSnapshot.docs.map(TopicModel.fromFirestore).toList();
    }

    final snapshot =
    await FirebaseFirestore.instance.collection('cluster_topics_4').get();
    final topics = snapshot.docs.map(TopicModel.fromFirestore).toList();

    topics.sort((a, b) => b.articleCount.compareTo(a.articleCount));
    return topics;
  }
}
