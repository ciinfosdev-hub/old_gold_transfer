
import 'package:flutter/foundation.dart';


import '../../../core/providers/base_provider.dart';

import '../models/login_response_model.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';


class AuthProvider extends BaseProvider<LoginResponseModel> {
  AuthProvider({AuthService? authService})
      : _authService = authService ?? AuthService();

  final AuthService _authService;

  // PASSWORD VISIBILITY

  bool _isObscure = true;

  bool get isObscure => _isObscure;

  void toggleVisibility() {
    _isObscure = !_isObscure;
    notifyListeners();
  }

  // LOGIN DATA

  LoginResponseModel? get loginData => data;

  LoginResult? get userData => loginData?.firstResult;
  // GET LOGGED-IN EMPLOYEE CODE
  String? get employeeCode => userData?.employeeCode;

  bool get isLoggedIn => loginData?.isSuccess ?? false;

  // LOGIN API
  Future<bool> loginUser(UserModel userModel) async {
    if (isLoading) return false;

    String? realError; // temporary

    final response = await execute<LoginResponseModel>(
      request: () async {
        try {
          return await _authService.login(userModel: userModel);
        } catch (e, stack) {
          realError = e.toString();
          debugPrint('LOGIN ERROR: $e');
          debugPrint('$stack');
          rethrow;
        }
      },
      defaultError: 'Unable to connect to the server. Please try again.',
    );

    if (response == null) {
      setData(null, notify: false);

      // temporary: show the real error on the phone screen
      if (realError != null) setError(realError);

      return false;
    }

    if (!response.isSuccess) {
      setData(null, notify: false);

      setError(
        'Invalid employee code or password.',
      );

      return false;
    }

    setData(response, notify: false);
    setError(null, notify: false);
    notifyListeners();

    if (kDebugMode) {
      debugPrint('Login successful: ${userData?.status}');
    }

    return true;
  }
  //
  // Future<bool> loginUser(UserModel userModel) async {
  //   if (isLoading) return false;
  //
  //   final response = await execute<LoginResponseModel>(
  //     request: () => _authService.login(userModel: userModel),
  //     defaultError: 'Unable to connect to the server. Please try again.',
  //   );
  //
  //   if (response == null) {
  //     setData(null, notify: false);
  //     return false;
  //   }
  //
  //   if (!response.isSuccess) {
  //     setData(null, notify: false);
  //
  //     setError(
  //       'Invalid employee code or password.',
  //     );
  //
  //     return false;
  //   }
  //
  //   setData(response, notify: false);
  //   setError(null, notify: false);
  //   notifyListeners();
  //
  //   if (kDebugMode) {
  //     debugPrint('Login successful: ${userData?.status}');
  //   }
  //
  //   return true;
  // }

  // LOGOUT

  void logoutUser() {
    _isObscure = true;
    reset();
  }
}
