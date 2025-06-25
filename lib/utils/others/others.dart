

import 'package:intl/intl.dart';

bool isEmailValid(String email) {
  const pattern = r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+";
  final regex = RegExp(pattern);
  return regex.hasMatch(email);
}

setDobDate(DateTime date, {String? format}) {
  return DateFormat(format ?? 'dd MMM, yyyy').format(date);
}
