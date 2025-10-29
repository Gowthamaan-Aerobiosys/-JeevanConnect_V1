import 'package:flutter/cupertino.dart';

/// Screens
import '../features/boot/boot.dart' show BootScreen, IpForm, OpeningScreen;

import '../features/authentication/authentication.dart'
    show LoginScreen, SignupScreen, VerificationCodeScreen;
import '../features/home/home.dart' show JCHome;

class RoutesConfig {
  Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case 'boot':
        return CupertinoPageRoute(builder: (_) => const BootScreen());
      case 'ipform':
        return CupertinoPageRoute(builder: (_) => const IpForm());
      case 'opening':
        return CupertinoPageRoute(builder: (_) => const OpeningScreen());
      case 'login':
        return CupertinoPageRoute(builder: (_) => const LoginScreen());
      case 'signup':
        return CupertinoPageRoute(builder: (_) => const SignupScreen());
      case 'otpVerification':
        return CupertinoPageRoute(
            builder: (_) => VerificationCodeScreen(
                userData: (settings.arguments as Map)['userData']));
      case 'home':
        return CupertinoPageRoute(builder: (_) => const JCHome());
      default:
        return CupertinoPageRoute(builder: (_) => const Placeholder());
    }
  }
}
