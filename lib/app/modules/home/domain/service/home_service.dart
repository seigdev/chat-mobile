import 'package:chatapp/app/modules/authentication/data/models/user_model.dart';
import 'package:chatapp/app/shared/classes/firestore.dart';
import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final homeSerivceProvider = Provider<HomeService>((ref) {
  return HomeService();
});

class HomeService {
  Future<ServiceResponse<List<UserModel>>> fetchFriends() async {
    return serveFuture(
      function: (fail) async {
        final r = await FIRESTORE.readCollection("users");

        log(r);

        if (r.isEmpty) {
          return fail("There are no friends to chat with.");
        }

        if (r.isNotEmpty) {
          final users = r.map((user) => UserModel.fromJson(user)).toList();

          return users;
        }

        return fail(defaultError);
      },
    );
  }
}
