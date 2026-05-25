class NewsModel {
  final String title;
  final String? image;
  final String? author;
  final String category;

  NewsModel({
    required this.title,
    this.image,
    this.author,
    required this.category,
  });
}