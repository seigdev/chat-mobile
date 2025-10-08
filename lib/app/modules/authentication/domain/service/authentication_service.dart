import 'package:chatapp/app/modules/authentication/data/models/login_model.dart';
import 'package:chatapp/app/modules/authentication/data/models/register_model.dart';
import 'package:chatapp/app/modules/authentication/data/models/user_model.dart';
import 'package:chatapp/app/shared/classes/firestore.dart';

import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AuthenticationService {
  static final FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  static Future<ServiceResponse<UserModel?>> login(LoginModel model) async {
    return serveFuture(
      function: (fail) async {
        final r = await firebaseAuth.signInWithEmailAndPassword(
            email: model.emailorPhone, password: model.password);

        log(r.user);

        if (r.user != null) {
          final user = await fetchUserData(r.user);
          return user.data;
        }

        return fail("something went wrong!");
      },
    );
  }

  static Future<ServiceResponse<User>> register(RegisterModel model) async {
    return serveFuture(
      function: (fail) async {
        final r = await firebaseAuth.createUserWithEmailAndPassword(
          email: model.emailAddress,
          password: model.password,
        );

        if (r.user != null) {
          await addUserToDatabase(r.user!, model);
          return r.user!;
        }

        return fail("something went wrong!");
      },
    );
  }

  static Future<void> addUserToDatabase(User user, RegisterModel model) async {
    await FIRESTORE.post(
      "users",
      user.uid,
      {
        "id": user.uid,
        "name": model.name,
        "emailAddress": model.emailAddress,
        "phoneNumber": model.phoneNumber,
      },
    );
  }

  static Future<ServiceResponse<UserModel>> fetchUserData(User? model) async {
    return serveFuture(
      function: (fail) async {
        final r = await FIRESTORE.readDoc("users", model!.uid);

        if (r.isNotEmpty) {
          return UserModel.fromJson(r);
        }

        return fail(errorMessage);
      },
    );
  }
}

final userProvider = StateProvider<UserModel?>((ref) {
  return null;
});
