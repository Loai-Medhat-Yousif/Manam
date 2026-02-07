import 'package:easy_localization/easy_localization.dart';

class PasswordValidator {
  static String? validate(String password, {bool isSignUp = false}) {
    if (password.isEmpty) {
      return 'Auth_Password_Empty'.tr();
    }

    if (isSignUp) {
      if (password.length < 8) {
        return 'Auth_Password_Too_Short'.tr();
      }

      if (!password.contains(RegExp(r'[A-Z]'))) {
        return 'Auth_Password_Not_Having_Uppercase'.tr();
      }

      if (!password.contains(RegExp(r'[a-z]'))) {
        return 'Auth_Password_Not_Having_Lowercase'.tr();
      }

      if (!password.contains(RegExp(r'[0-9]'))) {
        return 'Auth_Password_Not_Having_Number'.tr();
      }

      if (!password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
        return 'Auth_Password_Not_Having_Special'.tr();
      }
    }

    return null;
  }

  static String? validateConfirmPassword(
    String password,
    String confirmPassword,
  ) {
    if (confirmPassword.isEmpty) {
      return 'Auth_Confirm_Password_Empty'.tr();
    }

    if (password != confirmPassword) {
      return 'Auth_Passwords_Not_Match'.tr();
    }

    return null;
  }
}
