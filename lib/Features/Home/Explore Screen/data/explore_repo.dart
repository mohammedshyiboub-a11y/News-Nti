import 'package:dartz/dartz.dart';
import 'model_explore.dart';

abstract class ExploreRepo {
  Future<Either<String, List<ArticleModel>>> fetchArticles({required String category});
}

class ExploreRepoImpl implements ExploreRepo {
  @override
  Future<Either<String, List<ArticleModel>>> fetchArticles({required String category}) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final allArticles = [
      const ArticleModel(
        title: 'Uncovering the Hidden Gems of the Amazon Forest',
        authorName: 'Mr. Lana Kub',
        authorImage: 'https://i.pravatar.cc/150?u=lana',
        date: 'May 1, 2023',
        imageUrl: 'https://images.unsplash.com/photo-1516026672322-bc52d61a55d5?q=80&w=1000&auto=format&fit=crop',
        category: 'Travel',
      ),
      const ArticleModel(
        title: "Experience the Serenity of Japan's Traditional...",
        authorName: 'Matthew Berge',
        authorImage: 'https://i.pravatar.cc/150?u=matthew',
        date: 'Apr 17, 2023',
        imageUrl: 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?q=80&w=1000&auto=format&fit=crop',
        category: 'Travel',
      ),
      const ArticleModel(
        title: 'Experience vs. Education: What Matters More in...',
        authorName: 'Robin Wilkinson',
        authorImage: 'https://i.pravatar.cc/150?u=robin',
        date: 'Apr 20, 2023',
        imageUrl: 'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?q=80&w=1000&auto=format&fit=crop',
        category: 'Technology',
      ),
      const ArticleModel(
        title: 'Harnessing the Power of Experience: How to Use...',
        authorName: 'Phillip Paucek',
        authorImage: 'https://i.pravatar.cc/150?u=phillip',
        date: 'Apr 29, 2023',
        imageUrl: 'https://images.unsplash.com/photo-1518770660439-4636190af475?q=80&w=1000&auto=format&fit=crop',
        category: 'Technology',
      ),
      const ArticleModel(
        title: 'The Role of Experience in Developing Emotional...',
        authorName: 'Gilberto Jacobson',
        authorImage: 'https://i.pravatar.cc/150?u=gilberto',
        date: 'May 2, 2023',
        imageUrl: 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?q=80&w=1000&auto=format&fit=crop',
        category: 'Business',
      ),
      const ArticleModel(
        title: 'From Failure to Success: How Experience Can Hel...',
        authorName: 'Faith Smitham',
        authorImage: 'https://i.pravatar.cc/150?u=faith',
        date: 'May 6, 2023',
        imageUrl: 'https://images.unsplash.com/photo-1491336477066-31156b5e4f35?q=80&w=1000&auto=format&fit=crop',
        category: 'Health',
      ),
      const ArticleModel(
        title: 'The Benefits of Multidisciplinary...',
        authorName: 'Sophie Larkin',
        authorImage: 'https://i.pravatar.cc/150?u=sophie',
        date: 'May 10, 2023',
        imageUrl: 'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?q=80&w=1000&auto=format&fit=crop',
        category: 'Science',
      ),
      const ArticleModel(
        title: 'Experience and Creativity: Exploring the Connection...',
        authorName: "Glenn O'Conner",
        authorImage: 'https://i.pravatar.cc/150?u=glenn',
        date: 'May 13, 2023',
        imageUrl: 'https://images.unsplash.com/photo-1499750310107-5fef28a66643?q=80&w=1000&auto=format&fit=crop',
        category: 'Art',
      ),
    ];

    if (category.toLowerCase() == 'all') {
      return Right(allArticles);
    } else {
      final filtered = allArticles.where((a) => a.category?.toLowerCase() == category.toLowerCase()).toList();
      return Right(filtered);
    }
  }
}
