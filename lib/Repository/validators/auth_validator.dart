class AuthValidator {
  final String? emailError;
  final String? passwordError;
  final String? confirmPasswordError;
  final String? usernameError;
  final String? imageError;

  final bool isValid;

  AuthValidator({
    this.emailError,
    this.passwordError,
    this.confirmPasswordError,
    this.usernameError,
    this.imageError,
  }) : isValid =
           emailError == null &&
           passwordError == null &&
           confirmPasswordError == null &&
           usernameError == null &&
           imageError == null;

  String get combinedErrorMessage {
    final errors = [
      emailError,
      passwordError,
      confirmPasswordError,
      usernameError,
      imageError,
    ].where((error) => error != null).toList();

    return errors.join('\n');
  }
}
