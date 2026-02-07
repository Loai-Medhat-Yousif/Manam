import 'dart:io';

import 'package:manam/Repository/validators/auth_validator.dart';
import 'package:manam/Repository/validators/email_validator.dart';
import 'package:manam/Repository/validators/password_validator.dart';
import 'package:manam/Repository/validators/user_image_validator.dart';
import 'package:manam/Repository/validators/username_validator.dart';

class AuthValidationService {
  static AuthValidator validateSignIn({
    required String email,
    required String password,
  }) {
    return AuthValidator(
      emailError: EmailValidator.validate(email),
      passwordError: PasswordValidator.validate(password),
    );
  }

  static AuthValidator validateSignUp({
    required String email,
    required String password,
    required String confirmPassword,
    required String username,
    File? image,
    bool imageRequired = false,
  }) {
    return AuthValidator(
      emailError: EmailValidator.validate(email),
      passwordError: PasswordValidator.validate(password, isSignUp: true),
      confirmPasswordError: PasswordValidator.validateConfirmPassword(
        password,
        confirmPassword,
      ),
      usernameError: UsernameValidator.validate(username),
      imageError: ImageValidator.validate(image, isRequired: imageRequired),
    );
  }

  static AuthValidator validateChangePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) {
    return AuthValidator(
      passwordError: PasswordValidator.validate(newPassword, isSignUp: true),
      confirmPasswordError: PasswordValidator.validateConfirmPassword(
        newPassword,
        confirmPassword,
      ),
    );
  }
}
