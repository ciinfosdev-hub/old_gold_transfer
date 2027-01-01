// lib/features/auth/viewmodel/biometric_auth_provider.dart
import 'package:flutter/foundation.dart';


import '../models/user_model.dart';
import '../services/biometric_auth_service.dart';
import 'auth_provider.dart';

class BiometricAuthProvider extends ChangeNotifier {
  final BiometricAuthService _service = BiometricAuthService.instance;

  bool _isLoading = false;
  bool _isEnabled = false;
  String? _error;

  bool get isLoading => _isLoading;
  bool get isEnabled => _isEnabled;
  String? get error => _error;

  Future<bool> isAvailable() => _service.isBiometricAvailable();

  Future<bool> loadStatus() async {
    _isEnabled = await _service.isBiometricEnabled();
    notifyListeners();
    return _isEnabled;
  }

  /// Fingerprint / Face ID, then the normal login API with saved credentials
  Future<bool> biometricLogin(AuthProvider authProvider) async {
    if (_isLoading) return false;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      if (!await _service.authenticate()) {
        _error = 'Authentication failed';
        return false;
      }

      final username = await _service.getUsername();
      final password = await _service.getPassword();

      if (username == null || password == null) {
        _error = 'No saved credentials';
        return false;
      }

      final success = await authProvider.loginUser(
        UserModel(userCode: username, password: password),
      );

      if (!success) _error = authProvider.error;
      return success;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> savedUsername() => _service.getUsername();

  Future<void> enableBiometric(String username, String password) async {
    await _service.enableBiometricLogin(username, password);
    _isEnabled = true;
    notifyListeners();
  }

  Future<void> disableBiometric() async {
    await _service.disableBiometricLogin();
    _isEnabled = false;
    notifyListeners();
  }
}