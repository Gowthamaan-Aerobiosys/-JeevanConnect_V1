class AppUrls {
  static String _ip = "192.168.246.246";

  setIp(ip) {
    _ip = ip;
  }

  /// Domain
  static final domain = "http://$_ip:80";

  /// Authorization
  static final signup = Uri.parse("$domain/api/auth/signup/");
  static final signin = Uri.parse("$domain/api/auth/signin/");
  static final signout = Uri.parse("$domain/api/auth/signout/");
  static final validateSession = Uri.parse("$domain/api/auth/iam/");
  static final requestOtp = Uri.parse("$domain/api/auth/verify_email/");
}
