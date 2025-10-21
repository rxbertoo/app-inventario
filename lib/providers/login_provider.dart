import 'package:app_economia/models/user.dart';
import 'package:flutter/material.dart';

class LoginProvider extends ChangeNotifier {
  /*
  User? _user = User(
    userId: "2",
    name: "Carlos Hernandez Gomez",
    position: "Disenador",
    plaza: "Creativo",
    level: "Confianzar",
  );
  */

  User? _user;
  User? get user => _user;

  void setUser(User user) {
    _user = user;
    notifyListeners();
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}
