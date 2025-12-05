import 'package:camera/camera.dart';
import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/utils/constants/app_urls.dart';
import 'package:desa/utils/constants/enum.dart';

class NutritionDiaryRepository {
  NetworkApiServices services = NetworkApiServices();

  Future<ResponseType> getSearchMeal(MapSS query) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.searchMealFromProgress,
          method: HttpMethod.get,
          queryParams: query
      );
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> getConsumedMealData() async {
    try {
      return await services.sendHttpRequestTrilok(
        url: AppUrls.getConsumedMeal,
        method: HttpMethod.get,
      );
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> deleteConsumedMeal(String id) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.deleteConsumedMeal, method: HttpMethod.delete, id: id);
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> getDietSummaryData(MapSS body) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.getDietSummaryData, method: HttpMethod.post, body: body);
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> addMeal(MapSS body) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.addMeal, method: HttpMethod.post, body: body);
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> editMeal(MapSS body, String id) async {
    try {
      return await services.sendHttpRequestTrilok(
          id: id, url: AppUrls.editMeal, method: HttpMethod.put, body: body);
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> addScannedMeal(MapSS body, XFile imageFile) async {
    try {
      return await services.sendMultipartRequest(
          url: AppUrls.addScannedMeal,
          data: body,
          file: {"Meal_Image_url": imageFile}
          );
    } catch (e) {
      throw e;
    }
  }
}
