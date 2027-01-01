
import '../../../core/network/api_service.dart';
import '../../../core/network/api_urls.dart';

import '../models/login_response_model.dart';
import '../models/user_model.dart';


class AuthService {
  Future<LoginResponseModel?> login({
    required UserModel userModel,
  }) {
    return ApiService.post<LoginResponseModel>(
      url: AppUrls.login,
      headers: AppUrls.header,
      body: {
        'Username': userModel.userCode,
        'Password': userModel.password,
      },
      fromJson: LoginResponseModel.fromJson,
      logRequest: true,
      logResponse: true,
    );
  }
}
