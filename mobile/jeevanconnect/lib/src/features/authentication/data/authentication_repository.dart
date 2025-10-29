import 'dart:convert' as convert;

import 'package:http/http.dart' as http;
import 'package:objectbox/objectbox.dart';

import '../../../config/data/database.dart';
import '../../../config/data/urls.dart';
import '../../../exception/exception.dart';
import '../domain/user.dart';

class AuthenticationRepository {
  static User? _user;
  static bool _isUserSignedIn = false;
  static Box<User?>? _box;
  static Map<String, String> _headers = {};

  init() {
    _box = Database().store.box<User>();
    if (_box?.isEmpty() ?? true) {
      _isUserSignedIn = false;
      return;
    } else {
      _isUserSignedIn = true;
      _user = _box?.getAll()[0];
      _makeHeaders(_user!.token);
      validateSession();
      print("Called: $isUserSignedIn");
      return;
    }
  }

  Future<void> validateSession() async {
    try {
      final response =
          await http.get(AppUrls.validateSession, headers: _headers);
      await _handleValidateSessionResponse(response);
    } catch (exception) {
      _isUserSignedIn = false;
      _box?.removeAll();
    }
  }

  Future<bool> signup({required userData}) async {
    try {
      final response = await http.post(AppUrls.signup, body: userData);
      if (response.statusCode == 302) {
        String url = response.headers['location'] ?? " ";
        final getResponse = await http.get(Uri.parse(url));
        return _handleSignupResponse(getResponse);
      }
      return _handleSignupResponse(response);
    } catch (exception) {
      rethrow;
    }
  }

  Future<String?> requestOtp({required userData}) async {
    try {
      final response = await http.post(AppUrls.requestOtp, body: userData);
      if (response.statusCode == 302) {
        String url = response.headers['location'] ?? " ";
        final getResponse = await http.get(Uri.parse(url));
        return _handleRequestOTPResponse(getResponse);
      }
      return _handleRequestOTPResponse(response);
    } catch (exception) {
      rethrow;
    }
  }

  Future<bool> signin({required String email, required String password}) async {
    final response =
        await http.post(AppUrls.signin, body: _cleanBodyData(email, password));
    if (response.statusCode == 302) {
      String url = response.headers['location'] ?? " ";
      final getResponse = await http.get(Uri.parse(url));
      return await _handleSigninResponse(getResponse);
    }
    return await _handleSigninResponse(response);
  }

  Future<bool> signout() async {
    final response = await http.post(
      AppUrls.signout,
      body: _cleanBodyData(_user!.email, ""),
      headers: _headers,
    );
    if (response.statusCode == 302) {
      String url = response.headers['location'] ?? " ";
      final getResponse = await http.get(Uri.parse(url));
      return _handleSignoutResponse(getResponse);
    }
    return _handleSignoutResponse(response);
  }

  _handleSigninResponse(http.Response response) async {
    if (response.statusCode == 200) {
      var result = convert.jsonDecode(response.body);
      _user = User.fromJson(result['data']);
      _box?.removeAll();
      _box?.put(_user);
      _isUserSignedIn = true;
      _makeHeaders(result['data']['tokens']);
      return true;
    } else {
      _isUserSignedIn = false;
      _box!.removeAll();
      switch (response.statusCode) {
        case 400:
          throw AuthenticationException.invalidCredentials;
        case 401:
          throw AuthenticationException.invalidCredentials;
        case 500:
          throw AppException.serverError;
        default:
          throw AppException.localError;
      }
    }
  }

  _handleSignoutResponse(http.Response response) {
    if (response.statusCode == 200) {
      _isUserSignedIn = false;
      _box?.removeAll();
      return true;
    } else {
      throw AppException.serverError;
    }
  }

  _handleSignupResponse(http.Response response) {
    if (response.statusCode == 201) {
      return true;
    } else {
      switch (response.statusCode) {
        case 503:
          throw AppException.serviceUnavailable;
        case 500:
          throw AppException.serverError;
        default:
          throw AppException.localError;
      }
    }
  }

  _handleRequestOTPResponse(http.Response response) {
    if (response.statusCode == 200) {
      var result = convert.jsonDecode(response.body);
      return result["data"]["otp"].toString();
    } else {
      switch (response.statusCode) {
        case 503:
          throw AppException.serviceUnavailable;
        case 500:
          throw AppException.serverError;
        default:
          throw AppException.localError;
      }
    }
  }

  _handleValidateSessionResponse(http.Response response) async {
    if (response.statusCode == 200) {
      return true;
    } else {
      switch (response.statusCode) {
        case 403:
          _isUserSignedIn = false;
          _box?.removeAll();
          break;
        case 500:
          throw AppException.serverError;
        default:
          throw AppException.localError;
      }
    }
  }

  _cleanBodyData(email, data, {String key = 'password'}) =>
      {"email": email.trim(), key: data.trim()};

  _makeHeaders(token) {
    _headers = {'Authorization': '$token'};
  }

  bool get isUserSignedIn => _isUserSignedIn;
  Map<String, String> get headers => _headers;
  User get currentUser => _user!;
}
