import 'package:chatapp/app/modules/authentication/data/models/user_model.dart';
import 'package:chatapp/app/modules/home/domain/service/home_service.dart';
import 'package:chatapp/core/framework/service_response.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final friendsProvider =
    FutureProvider<ServiceResponse<List<UserModel>>>((ref) async {
  return ref.read(homeSerivceProvider).fetchFriends();
});
