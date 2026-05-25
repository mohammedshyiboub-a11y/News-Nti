class ArticleModel {
  final String title;
  final String authorName;
  final String authorImage;
  final String date;
  final String? imageUrl;
  final String? url;
  final String? category;
  final bool isFeatured;
  final bool isBookmarked;

  const ArticleModel({
    required this.title,
    required this.authorName,
    required this.authorImage,
    required this.date,
    this.imageUrl,
    this.url,
    this.category,
    this.isFeatured = false,
    this.isBookmarked = false,
  });

  ArticleModel copyWith({
    String? title,
    String? authorName,
    String? authorImage,
    String? date,
    String? imageUrl,
    String? url,
    String? category,
    bool? isFeatured,
    bool? isBookmarked,
  }) {
    return ArticleModel(
      title: title ?? this.title,
      authorName: authorName ?? this.authorName,
      authorImage: authorImage ?? this.authorImage,
      date: date ?? this.date,
      imageUrl: imageUrl ?? this.imageUrl,
      url: url ?? this.url,
      category: category ?? this.category,
      isFeatured: isFeatured ?? this.isFeatured,
      isBookmarked: isBookmarked ?? this.isBookmarked,
    );
  }

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      title: json['title'] ?? '',
      authorName: json['author'] ?? 'Unknown',
      authorImage: json['authorImage'] ?? '',
      date: _formatDate(json['publishedAt']),
      imageUrl: json['urlToImage'],
      url: json['url'],
      category: json['source'] != null ? json['source']['name'] : null,
    );
  }

  static String _formatDate(String? rawDate) {
    if (rawDate == null) return '';
    try {
      final dt = DateTime.parse(rawDate);
      const months = [
        '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      return '${months[dt.month]} ${dt.day}, ${dt.year}';
    } catch (_) {
      return rawDate;
    }
  }
}
