import 'package:flutter/cupertino.dart';
import 'package:riding_app/infrastructure/models/rider.dart';

import '../infrastructure/models/user.dart';

class UserProvider extends ChangeNotifier {
  UserModel? _userModel;
  RiderModel? _riderModel;

  void saveUserDetails(UserModel? userModel) {
    _userModel = userModel;
    notifyListeners();
  }

  void saveRiderData(RiderModel? riderModel) {
    _riderModel = riderModel;
    notifyListeners();
  }

  UserModel? getUserDetails() => _userModel;

  RiderModel? getRiderDetails() => _riderModel;
}
