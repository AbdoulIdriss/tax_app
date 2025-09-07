class NewsArticle {
  final String id;
  final String title;
  final String date;
  final String content;
  final List<String> tags;
  final bool isUrgent;
  final bool isForYou;

  NewsArticle({
    required this.id,
    required this.title,
    required this.date,
    required this.content,
    required this.tags,
    this.isUrgent = false,
    this.isForYou = false,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      date: json['date'] ?? '',
      content: json['content'] ?? '',
      tags: List<String>.from(json['tags'] ?? []),
      isUrgent: json['isUrgent'] ?? false,
      isForYou: json['isForYou'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'date': date,
      'content': content,
      'tags': tags,
      'isUrgent': isUrgent,
      'isForYou': isForYou,
    };
  }
}
