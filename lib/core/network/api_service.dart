
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiService {
  ApiService._();

  static const Duration _defaultTimeout = Duration(seconds: 30);

  // ============================================================
  // POST
  // ============================================================

  static Future<T?> post<T>({
    required Uri url,
    Map<String, String>? headers,
    Object? body,
    required T Function(Map<String, dynamic>) fromJson,
    T Function(dynamic)? fromResponse,
    Duration timeout = _defaultTimeout,
    bool logRequest = true,
    bool logResponse = true,
  }) async {
    try {
      if (kDebugMode && logRequest) {
        debugPrint('🌐 POST: $url');
        debugPrint('📤 Headers: $headers');
        debugPrint('📤 Body: $body');
      }

      final response = await http
          .post(url, headers: headers, body: body)
          .timeout(timeout);

      final responseBody = utf8.decode(response.bodyBytes);

      if (kDebugMode && logResponse) {
        debugPrint('📥 Status Code: ${response.statusCode}');
        debugPrint('📥 Response: $responseBody');
      }

      if (!_isSuccessStatus(response.statusCode)) {
        if (logResponse) {
          _logHttpError(statusCode: response.statusCode, body: responseBody);
        }

        return null;
      }

      if (responseBody.trim().isEmpty) {
        _logError('Empty API response');

        return null;
      }

      final dynamic decoded = jsonDecode(responseBody);

      if (fromResponse != null) {
        return fromResponse(decoded);
      }

      if (decoded is! Map<String, dynamic>) {
        _logError('Invalid JSON format. Expected JSON object.');

        return null;
      }

      return fromJson(decoded);
    } on TimeoutException {
      _logError('Request timed out');

      return null;
    } on SocketException catch (e) {
      _logError('SocketException: ${e.message}');

      return null;
    } on HandshakeException catch (e) {
      _logError('HandshakeException: ${e.message}');

      return null;
    } on FormatException catch (e) {
      _logError('Invalid JSON: ${e.message}');

      return null;
    } on http.ClientException catch (e) {
      _logError('ClientException: ${e.message}');

      return null;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        debugPrint('❌ Unexpected API error: $e');

        debugPrintStack(stackTrace: stackTrace);
      }

      return null;
    }
  }

  // ============================================================
  // GET
  // ============================================================

  static Future<T?> get<T>({
    required Uri url,
    Map<String, String>? headers,
    required T Function(Map<String, dynamic>) fromJson,
    Duration timeout = _defaultTimeout,
    bool logRequest = true,
    bool logResponse = true,
  }) async {
    try {
      if (kDebugMode && logRequest) {
        debugPrint('🌐 GET: $url');
        debugPrint('📤 Headers: $headers');
      }

      final response = await http.get(url, headers: headers).timeout(timeout);

      final responseBody = utf8.decode(response.bodyBytes);

      if (kDebugMode && logResponse) {
        debugPrint('📥 Status Code: ${response.statusCode}');
        debugPrint('📥 Response: $responseBody');
      }

      if (!_isSuccessStatus(response.statusCode)) {
        if (logResponse) {
          _logHttpError(statusCode: response.statusCode, body: responseBody);
        }

        return null;
      }

      if (responseBody.trim().isEmpty) {
        _logError('Empty API response');

        return null;
      }

      final dynamic decoded = jsonDecode(responseBody);

      if (decoded is! Map<String, dynamic>) {
        _logError('Invalid JSON format. Expected JSON object.');

        return null;
      }

      return fromJson(decoded);
    } on TimeoutException {
      _logError('Request timed out');

      return null;
    } on SocketException catch (e) {
      _logError('SocketException: ${e.message}');

      return null;
    } on HandshakeException catch (e) {
      _logError('HandshakeException: ${e.message}');

      return null;
    } on FormatException catch (e) {
      _logError('Invalid JSON: ${e.message}');

      return null;
    } on http.ClientException catch (e) {
      _logError('ClientException: ${e.message}');

      return null;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        debugPrint('❌ Unexpected API error: $e');

        debugPrintStack(stackTrace: stackTrace);
      }

      return null;
    }
  }

  // ============================================================
  // POST - RAW MAP RESPONSE
  // ============================================================

  static Future<Map<String, dynamic>?> postMap({
    required Uri url,
    Map<String, String>? headers,
    Object? body,
    Duration timeout = _defaultTimeout,
  }) async {
    try {
      if (kDebugMode) {
        debugPrint('🌐 POST: $url');
        debugPrint('📤 Body: $body');
      }

      final response = await http
          .post(url, headers: headers, body: body)
          .timeout(timeout);

      final responseBody = utf8.decode(response.bodyBytes);

      if (kDebugMode) {
        debugPrint('📥 Status Code: ${response.statusCode}');

        debugPrint('📥 Response: $responseBody');
      }

      if (!_isSuccessStatus(response.statusCode)) {
        return null;
      }

      if (responseBody.trim().isEmpty) {
        return null;
      }

      final decoded = jsonDecode(responseBody);

      if (decoded is Map<String, dynamic>) {
        return decoded;
      }

      return null;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        debugPrint('❌ API error: $e');

        debugPrintStack(stackTrace: stackTrace);
      }

      return null;
    }
  }

  // ============================================================
  // SUCCESS STATUS
  // ============================================================

  static bool _isSuccessStatus(int statusCode) {
    return statusCode >= 200 && statusCode < 300;
  }

  // ============================================================
  // HTTP ERROR
  // ============================================================

  static void _logHttpError({required int statusCode, required String body}) {
    if (!kDebugMode) {
      return;
    }

    debugPrint('❌ HTTP Error: $statusCode');

    debugPrint('❌ Response: $body');
  }

  // ============================================================
  // GENERAL ERROR
  // ============================================================

  static void _logError(String message) {
    if (kDebugMode) {
      debugPrint('❌ $message');
    }
  }
}
