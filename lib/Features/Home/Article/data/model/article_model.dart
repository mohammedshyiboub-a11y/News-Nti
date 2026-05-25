class ArticleModel {
  final String title;
  final String content;
  final String authorName;
  final String authorImage;
  final String publishedAt;
  final String imageUrl;
  final String url;
  final bool isBookmarked;

  ArticleModel({
    required this.title,
    required this.content,
    required this.authorName,
    required this.authorImage,
    required this.publishedAt,
    required this.imageUrl,
    required this.url,
    this.isBookmarked = false,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      title: json['title'] ?? '',
      content: json['content'] ?? json['description'] ?? '',
      authorName: json['author'] ?? 'Unknown',
      authorImage: '',
      publishedAt: json['publishedAt'] ?? '',
      imageUrl: json['urlToImage'] ?? '',
      url: json['url'] ?? '',
      isBookmarked: false,
    );
  }

  ArticleModel copyWith({
    String? title,
    String? content,
    String? authorName,
    String? authorImage,
    String? publishedAt,
    String? imageUrl,
    String? url,
    bool? isBookmarked,
  }) {
    return ArticleModel(
      title: title ?? this.title,
      content: content ?? this.content,
      authorName: authorName ?? this.authorName,
      authorImage: authorImage ?? this.authorImage,
      publishedAt: publishedAt ?? this.publishedAt,
      imageUrl: imageUrl ?? this.imageUrl,
      url: url ?? this.url,
      isBookmarked: isBookmarked ?? this.isBookmarked,
    );
  }
}
