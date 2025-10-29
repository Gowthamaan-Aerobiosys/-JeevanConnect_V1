import '../custom_exception.dart';

class AuthenticationException {
  static const invalidCredentials = CustomException(
      code: 400,
      key: "wrong-password",
      title: "Invalid credentials",
      displayMessage:
          "Either the email or password is incorrect. Try again or reset password.");
}
