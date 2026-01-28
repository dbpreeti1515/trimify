import 'package:desa/utils/constants/app_urls.dart';
import 'package:desa/utils/constants/enum.dart';

import '../../../data/datasources/remote/network_api_service.dart';

class AuthRepo {
  NetworkApiServices services = NetworkApiServices();

  // Auth
  Future<ResponseType> auth() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.auth,
        method: HttpMethod.get,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Login
  Future<ResponseType> login(MapSS body) async {
    try {
      return await services.sendHttpRequestWithoutToken(
        url: AppUrls.login,
        method: HttpMethod.post,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseType> signUp(MapSS body) async {
    try {
      return await services.sendHttpRequestTrilok(
        url: AppUrls.signUp,
        method: HttpMethod.post,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Change Password
  Future<ResponseType> changePassword(MapSS data) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.changePassword,
        method: HttpMethod.post,
        body: data,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Reset Password
  Future<ResponseType> resetPassword(MapSS data) async {
    try {
      return await services.sendHttpRequestWithoutToken(
        url: AppUrls.resetPassword,
        method: HttpMethod.post,
        body: data,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Logout
  Future<ResponseType> logout(MapSS body) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.logout,
        method: HttpMethod.post,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseType> refreshToken(MapSS body) async {
    try {
      return await services.sendHttpRequestTrilok(
        url: AppUrls.refreshToken,
        method: HttpMethod.post,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseType> setTimeZone(MapSS body) async {
    try {
      return await services.sendHttpRequestTrilok(
        url: AppUrls.setTimeZone,
        method: HttpMethod.post,
        body: body,


      );
    } catch (e) {
      rethrow;
    }
  }


  Future<ResponseType> fetchAllPrograms() async {
    try {
      return await services.sendHttpRequestTrilok(
        url: AppUrls.fetchAllPrograms,
        method: HttpMethod.get,
      );
    } catch (e) {
      rethrow;
    }
  }
  Future<ResponseType> addTransaction(MapSS body) async {
    try {
      return await services.sendHttpRequestTrilok(
        url: AppUrls.addTransaction,
        method: HttpMethod.post,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }





}
