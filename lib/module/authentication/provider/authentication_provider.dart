import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';

class AuthenticationProvider extends ChangeNotifier {
  bool tcPP = false;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool isRegister = false;
  void updateIsRegister(bool register) {
    isRegister = register;
    notifyListeners();
  }

  bool isPasswordObscured = true;
  void togglePasswordVisibility() {
    isPasswordObscured = !isPasswordObscured;
    notifyListeners();
  }

  bool isConfirmPasswordObscured = true;
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordObscured = !isConfirmPasswordObscured;
    notifyListeners();
  }

  void agreeTermsCPP() {
    tcPP = !tcPP;
    log("tcPP:$tcPP");
    notifyListeners();
  }

  Timer? _timer;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  int _sendOTPCount = 60;
  bool isTimerVisible = true;
  String getSendOTPCount() {
    return '${_sendOTPCount.toString().padLeft(2, '0')}s';
  }

  int get sendOTPCount => _sendOTPCount;
  void initTimer() {
    isTimerVisible = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_sendOTPCount > 0) {
        _sendOTPCount--;
        notifyListeners();
      } else {
        stopTimer();
        isTimerVisible = false;
        notifyListeners();
      }
    });
    notifyListeners();
  }

  void stopTimer() {
    _timer?.cancel();
  }

  void resetTimer() {
    _sendOTPCount = 60;
    isTimerVisible = true;
    initTimer();
    notifyListeners();
  }

  Future<void> resendOTP() async {
    if (_sendOTPCount <= 0) {
      resetTimer();
    }
  }
}
