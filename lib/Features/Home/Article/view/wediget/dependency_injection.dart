
import 'package:get_it/get_it.dart';

import '../../../Home Screen/manager/cubit/home_cubit.dart';
import '../../data/repo/article_repo.dart';
import '../../manager/cubit/article_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  getIt.registerLazySingleton<ArticleRepo>(() => ArticleRepoImpl());
  getIt.registerFactory<ArticleCubit>(() => ArticleCubit(getIt<ArticleRepo>()));
  getIt.registerFactory<HomeCubit>(() => HomeCubit());
}