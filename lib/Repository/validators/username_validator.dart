import 'package:easy_localization/easy_localization.dart';

class UsernameValidator {
  static String? validate(String username) {
    if (username.isEmpty) {
      return 'Auth_Username_Empty'.tr();
    }

    if (username.length < 3) {
      return 'Auth_Username_Too_Short'.tr();
    }

    if (username.length > 20) {
      return 'Auth_Username_Too_Long'.tr();
    }

    final usernameRegex = RegExp(r'^[a-zA-Z0-9_]+$');
    if (!usernameRegex.hasMatch(username)) {
      return 'Auth_Contain_Spesial_Characters'.tr();
    }

    return null;
  }
}
