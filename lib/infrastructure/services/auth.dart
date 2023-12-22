import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../application/app_state.dart';
import '../../application/error_string.dart';
import '../../application/sign_up_business_logic.dart';
import '../../application/user_provider.dart';
import '../../configuration/enums.dart';

class AuthServices with ChangeNotifier {
  FirebaseAuth _auth;
  late User? _user;
  Status _status = Status.Uninitialized;

  AuthServices.instance() : _auth = FirebaseAuth.instance {
    _auth.idTokenChanges().listen(_onAuthStateChanged);
  }

  ///Using Stream to listen to Authentication State
  Stream<User?> get authState => _auth.idTokenChanges();

  ///It will use to set the login State
  void setState(Status status) {
    _status = status;
    notifyListeners();
  }

  ///It will give the current user login State
  Status get status => _status;

  ///It will give the current firebase user.
  User? get user => _user;

  ///This method will authenticate users from Firebase.
  Future<User?> signIn(BuildContext context,
      {required String email, required String password}) async {
    try {
      setState(Status.Authenticating);
      UserCredential user = await _auth.signInWithEmailAndPassword(
          email: email, password: password);

      return user.user;
    }on FirebaseAuthException catch (e) {
      setState(Status.Unauthenticated);
      if (e.code == "INVALID_LOGIN_CREDENTIALS") {
        Provider.of<ErrorString>(context, listen: false)
            .saveErrorString("Email or Password is not valid.");
      } else {
        Provider.of<ErrorString>(context, listen: false)
            .saveErrorString(e.message!);
      }

      return null;
    }
  }

  ///This method will register user to firebase.
  Future<User?> signUp(BuildContext context,
      {required String email, required String password}) async {
    try {
      UserCredential user = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      return user.user;
    } on FirebaseAuthException catch (e) {
      Provider.of<ErrorString>(context, listen: false)
          .saveErrorString(e.message!);
      Provider.of<SignUpBusinessLogic>(context, listen: false)
          .setState(SignUpStatus.Failed);
      return null;
    }
  }

  ///This method will reset the password.
  Future forgotPassword(BuildContext context, {required String email}) async {
    try {
      setState(Status.Authenticating);
      await _auth.sendPasswordResetEmail(email: email);
      setState(Status.Authenticated);
    } on FirebaseAuthException catch (e) {
      Provider.of<ErrorString>(context, listen: false)
          .saveErrorString(e.message!);
      setState(Status.Unauthenticated);
      return null;
    }
  }

  ///Use to signOut user from firebase.
  Future signOut() async {
    _auth.signOut();
    _status = Status.Unauthenticated;
    notifyListeners();
    return Future.delayed(Duration.zero);
  }

  ///Constantly check for the users whether he loggedIn or loggedOut
  Future<User?> _onAuthStateChanged(User? firebaseUser) async {
    if (firebaseUser == null) {
      _status = Status.Unauthenticated;
    } else {
      _user = firebaseUser;
      _status = Status.Authenticated;
    }
  }

  Future<void> changePassword(BuildContext context,
      {required String currentPassword,
      required String newPassword,
      required String email}) async {
    Provider.of<AppState>(context, listen: false)
        .stateStatus(StateStatus.IsBusy);

    try {
      final loginUser = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: currentPassword);
      final cred =
          EmailAuthProvider.credential(email: email, password: currentPassword);

      await loginUser.user!
          .reauthenticateWithCredential(cred)
          .then((value) async {
        await loginUser.user!.updatePassword(newPassword).then((_) {
          Provider.of<AppState>(context, listen: false)
              .stateStatus(StateStatus.IsFree);
        });
      });
    } on FirebaseAuthException catch (e) {
      print(e.code);
      if (e.code == "wrong-password") {
        Provider.of<ErrorString>(context, listen: false)
            .saveErrorString("Le mot de passe n’est pas valide.");
      }
      setState(Status.Unauthenticated);
      Provider.of<AppState>(context, listen: false)
          .stateStatus(StateStatus.IsError);
      return null;
    }
  }

  Future<void> deleteAccount(BuildContext context,
      {required String email, required String password}) async {
    Provider.of<AppState>(context, listen: false)
        .stateStatus(StateStatus.IsBusy);

    var userProvider = Provider.of<UserProvider>(context, listen: false);
    print(userProvider.getUserDetails()!.docId.toString());
    try {
      final user = FirebaseAuth.instance.currentUser;
      final cred = EmailAuthProvider.credential(
          email: userProvider.getUserDetails()!.email.toString(),
          password: password);
      await user!.reauthenticateWithCredential(cred).then((value) async {
        await user.delete().then((_) async {
          await FirebaseAuth.instance.signInAnonymously();
          await FirebaseFirestore.instance
              .collection('userCollection')
              .doc(userProvider.getUserDetails()!.docId.toString())
              .delete();
        });
      });
      Provider.of<AppState>(context, listen: false)
          .stateStatus(StateStatus.IsFree);
    } on FirebaseAuthException catch (e) {
      print(e.message);
      Provider.of<ErrorString>(context, listen: false)
          .saveErrorString(e.message!);
      Provider.of<AppState>(context, listen: false)
          .stateStatus(StateStatus.IsError);
      return null;
    }
  }
}
