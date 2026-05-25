import '../../../../Core/Cache/cache_helper.dart';
import '../../../../Core/Cache/cache_keys.dart';
import '../models/user_model.dart';

class GetStartRepo {
  Future<void> saveUserData(UserModel user) async {
    await CacheHelper.setValue(key: 'userName', value: user.name);
    await CacheHelper.setValue(key: 'lat',      value: user.latitude);
    await CacheHelper.setValue(key: 'lon',      value: user.longitude);
    await CacheHelper.setValue(key: CacheKeys.firstOpen, value: false);
  }
}