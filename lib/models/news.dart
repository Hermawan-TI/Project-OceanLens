class News {
  final String title;
  //final String description;
  final String source;
  final String link;
  final String url;
  final String pubDate;
  final String image;

  final List<String>? content;
  //final String category;
   //final String sentiment;
  //final List<String> tags;

  News({
    required this.title,
    //required this.description,
    required this.source,
    required this.link,
    required this.url,
    required this.pubDate,

    required this.content,
    required this.image,
    //required this.category,
    //required this.sentiment,
    //required this.tags,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      title: json['title'] ?? '',
      //description: json['description'],
      source: json['source'] ?? '',
      link: json['link'] ?? '',
      url: json['url'] ?? '',
      pubDate: json['pubDate'] ?? '',
      content: List<String>.from(
        json["content"] ?? [],
      ),
      image: json["image"] ?? "",
      //category: json['category'],
      //sentiment: json['sentiment'],
      //tags: List<String>.from(json['tags'] ?? []),
    );
  }
}