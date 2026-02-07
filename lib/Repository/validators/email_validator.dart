import 'package:easy_localization/easy_localization.dart';

class EmailValidator {
  static String? validate(String email) {
    if (email.isEmpty) {
      return 'Auth_Email_Empty'.tr();
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$',
    );

    if (!emailRegex.hasMatch(email)) {
      return 'Auth_Email_Invalids'.tr();
    }

    return null;
  }
}
