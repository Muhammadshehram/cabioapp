import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:riding_app/application/user_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../configuration/enums.dart';
import '../infrastructure/models/user.dart';
import '../infrastructure/services/auth.dart';
import '../infrastructure/services/user.dart';

class LoginBusinessLogic {
  UserServices _userServices = UserServices();
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<UserModel> loginUserLogic(BuildContext context,
      {required String email, required String password}) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var login = Provider.of<AuthServices>(context, listen: false);
    var userProvider = Provider.of<UserProvider>(context, listen: false);
    var auth = Provider.of<AuthServices>(context, listen: false);
    UserModel? model;
    return login
        .signIn(context, email: email, password: password)
        .then((User? user) async {
      if (user != null) {
        return await _userServices
            .fetchUpdatedData(user.uid)
            .then((event) async {
          userProvider.saveUserDetails(event);

          prefs.setString("USER_DATA", userModelToJson(event));
          prefs.setBool("LOGIN_STATUS", true);
          auth.setState(Status.Authenticated);
          return event;
        });
      } else {
        return UserModel();
      }
    });
  }
}
