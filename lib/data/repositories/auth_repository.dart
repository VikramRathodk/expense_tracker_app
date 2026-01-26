import 'package:expense_tracker_app/config/constants/app_constants.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../data_sources/remote/auth_api.dart';
import '../models/auth_response_model.dart';

class AuthRepository {
  final AuthApi _authApi;
  final FlutterSecureStorage _secureStorage;

  AuthRepository(this._authApi, this._secureStorage);

  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    final response = await _authApi.login(email: email, password: password);
    
    if (response.success && response.data != null) {
      // Save token and email
      await _secureStorage.write(
        key: AppConstants.authTokenKey,
        value: response.data!.token,
      );
      await _secureStorage.write(
        key: AppConstants.userEmailKey,
        value: response.data!.email,
      );
    }
    
    return response;
  }

  Future<AuthResponseModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await _authApi.register(
      name: name,
      email: email,
      password: password,
    );
    
    if (response.success && response.data != null) {
      // Save token and email
      await _secureStorage.write(
        key: AppConstants.authTokenKey,
        value: response.data!.token,
      );
      await _secureStorage.write(
        key: AppConstants.userEmailKey,
        value: response.data!.email,
      );
    }
    
    return response;
  }

  Future<void> logout() async {
    await _secureStorage.deleteAll();
  }

  Future<bool> isLoggedIn() async {
    final token = await _secureStorage.read(key: AppConstants.authTokenKey);
    return token != null;
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: AppConstants.authTokenKey);
  }
}