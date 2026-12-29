import 'package:flutter/foundation.dart';

abstract class BaseProvider<T> extends ChangeNotifier {
  // ============================================================
  // LOADING
  // ============================================================

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  // ============================================================
  // DATA
  // ============================================================

  T? _data;

  T? get data => _data;

  bool get hasData => _data != null;

  // ============================================================
  // ERROR
  // ============================================================

  String? _error;

  String? get error => _error;

  bool get hasError => _error != null && _error!.isNotEmpty;

  // ============================================================
  // SET LOADING
  // ============================================================

  @protected
  void setLoading(bool value) {
    if (_isLoading == value) {
      return;
    }

    _isLoading = value;

    notifyListeners();
  }

  // ============================================================
  // SET DATA
  // ============================================================

  @protected
  void setData(T? value, {bool notify = true}) {
    _data = value;

    if (notify) {
      notifyListeners();
    }
  }

  // ============================================================
  // SET ERROR
  // ============================================================

  @protected
  void setError(String? value, {bool notify = true}) {
    _error = value;

    if (notify) {
      notifyListeners();
    }
  }

  // ============================================================
  // CLEAR ERROR
  // ============================================================

  void clearError() {
    if (_error == null) {
      return;
    }

    _error = null;

    notifyListeners();
  }

  // ============================================================
  // CLEAR DATA
  // ============================================================

  void clearData() {
    _data = null;

    notifyListeners();
  }

  // ============================================================
  // RESET
  // ============================================================

  void reset() {
    _isLoading = false;
    _data = null;
    _error = null;

    notifyListeners();
  }

  // ============================================================
  // EXECUTE
  // ============================================================

  Future<R?> execute<R>({
    required Future<R?> Function() request,
    String defaultError = 'Something went wrong. Please try again.',
  }) async {
    setLoading(true);

    setError(null, notify: false);

    try {
      final result = await request();

      if (result == null) {
        setError(defaultError, notify: false);
      }

      return result;
    } catch (e, stackTrace) {
      setError(defaultError, notify: false);

      if (kDebugMode) {
        debugPrint('🔴 Provider error: $e');

        debugPrintStack(stackTrace: stackTrace);
      }

      return null;
    } finally {
      setLoading(false);
    }
  }
}
