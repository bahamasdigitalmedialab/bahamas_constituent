// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
//
// import '../repository/auth_repo.dart';
//
// class AuthViewModel with ChangeNotifier {
//   Map<String, String> headers = {
//     "Content-Type": "application/json",
//     "Authorization": 'Bearer ',
//     "Connection": "Keep-Alive",
//     "Keep-Alive": "timeout=5, max=1000",
//   };
//   final _myRepo = AuthRepository();
//
//   bool _loading = false;
//   bool get loading => _loading;
//
//
//
//   setLoading(bool value) {
//     _loading = value;
//     notifyListeners();
//   }
//
// }
