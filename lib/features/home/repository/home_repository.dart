import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/utils/constants/app_urls.dart';
import 'package:desa/utils/constants/enum.dart';

class HomeRepository {
  NetworkApiServices services = NetworkApiServices();

  Future<ResponseType> getBlogsList() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getBlogCategory,
        method: HttpMethod.get,
      );
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> getBlogsListByID(String id) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.getBlogCategoryListByID, method: HttpMethod.get, id: id);
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> getExpirePlanCardData() async {
    try {
      return await services.sendHttpRequestTrilok(
        url: AppUrls.getExpirePlanCardData,
        method: HttpMethod.get,
      );
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> getSingleBlogsByID(String id) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.getSingleBlogById, method: HttpMethod.get, id: id);
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> getSessionData() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getSessionData,
        method: HttpMethod.get,
      );
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> getNotification() async {
    try {
      return await services.sendHttpRequestTrilok(
        url: AppUrls.getNotification,
        method: HttpMethod.get,
      );
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> getPrompt() async {
    try {
      return await services.sendHttpRequestTrilok(
        url: AppUrls.getPrompt,
        method: HttpMethod.get,
      );
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> getMealReminder() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.mealReminder,
        method: HttpMethod.get,
      );
    } catch (e) {
      throw e;
    }
  }
}
