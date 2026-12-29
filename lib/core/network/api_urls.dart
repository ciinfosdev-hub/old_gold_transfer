class AppUrls {
  AppUrls._();

  // ============================================================
  // APP INFO
  // ============================================================

  static const String version = '1.0.0+3';

  static const String currentVersion = version;
  //
  // Optional backend connection for production OCR.
  static const String kycOcrProxyUrl = String.fromEnvironment(
    'KYC_OCR_PROXY_URL',
  );

  // ============================================================
  // HEADERS
  // ============================================================

  static const Map<String, String> header = {
    'Content-Type': 'application/x-www-form-urlencoded',
  };

  // ============================================================
  // BASE URL
  // ============================================================

  // TEST API
  static const String baseUrl = 'https://1000acreapi.ciinfos.com:53760/OldGoldPurchaseTestApi/GetData.asmx';

  // MAIN API
  // static const String baseUrl =
  //     'https://esonxtapi.cgpil.in:53758/SoBranch.asmx';

  // ============================================================
  // URI BUILDER
  // ============================================================

  static Uri _u(String path) {
    return Uri.parse('$baseUrl/$path');
  }

  // ============================================================
  // AUTH
  // ============================================================

  // Login
  static Uri get login => _u('Login');
  static Uri get getdashboard => _u('GetDashboard');
  static Uri get saveAddressVerification => _u('SaveAddressVerifiction');
  static Uri get saveFieldVerification => _u('SaveFieldVerification');

}
