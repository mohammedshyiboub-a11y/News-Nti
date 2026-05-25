import '../../Explore Screen/data/model_explore.dart';

abstract class BookmarkRepo {
  List<ArticleModel> getBookmarks();
}

class BookmarkRepoImpl implements BookmarkRepo {
  @override
  List<ArticleModel> getBookmarks() {
    return [
      const ArticleModel(
        title: 'How to Setup Your Worksapce',
        authorName: 'Admin',
        authorImage: '',
        date: 'May 1, 2023',
        imageUrl: 'assets/images/popular1.png',
        url: 'Interior', 
      ),
      const ArticleModel(
        title: 'Discovering Hidden Gems: 8 Off-The-Beaten-Path...',
        authorName: 'Admin',
        authorImage: '',
        date: 'May 3, 2023',
        imageUrl: 'assets/images/popular2.png',
        url: 'Travel',
      ),
      const ArticleModel(
        title: 'Exploring the World\'s Best Beaches: Top 5 Picks',
        authorName: 'Admin',
        authorImage: '',
        date: 'May 5, 2023',
        imageUrl: 'assets/images/mountain.png',
        url: 'Travel',
      ),
      const ArticleModel(
        title: 'Travel Destinations That Won\'t Break the Bank',
        authorName: 'Admin',
        authorImage: '',
        date: 'May 7, 2023',
        imageUrl: 'assets/images/waterfall.png',
        url: 'Travel',
      ),
      const ArticleModel(
        title: 'How Working Remotely Will Make You More Happy',
        authorName: 'Admin',
        authorImage: '',
        date: 'May 9, 2023',
        imageUrl: 'assets/images/popular1.png',
        url: 'Business',
      ),
      const ArticleModel(
        title: 'Destinations for Authentic Local Experiences',
        authorName: 'Admin',
        authorImage: '',
        date: 'May 11, 2023',
        imageUrl: 'assets/images/popular2.png',
        url: 'Business',
      ),
      const ArticleModel(
        title: 'A Guide to Seasonal Gardening',
        authorName: 'Admin',
        authorImage: '',
        date: 'May 12, 2023',
        imageUrl: 'assets/images/mountain.png',
        url: 'Travel',
      ),
    ];
  }
}
