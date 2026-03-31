import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/utils/constants/app_urls.dart';
import 'package:desa/utils/constants/enum.dart';

class NutritionRepository {
  NetworkApiServices services = NetworkApiServices();

  Future<ResponseType> getNutritionAllPrograms() async {
    try {
      return await services.sendHttpRequestTrilok(
        url: AppUrls.getNutationAllPrograms,
        method: HttpMethod.get,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseType> getNutritionProgram(String id) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.getNutritionProgram, method: HttpMethod.get, id: id);
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseType> getApproveNonApproveFood(MapSS body) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.getApproveNonApproveFood,
          method: HttpMethod.post,
          body: body);
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseType> getFoodRecipesDetail(String id) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.getRecipesFoodDetail, method: HttpMethod.get, id: id);
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseType> getFoodDetailData(String id, MapSS body) async {
    try {
      return await services.sendHttpRequestTrilok(
        url: AppUrls.getFoodDetailData,
        method: HttpMethod.post,
        id: id,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Future<ResponseType> getNonApproveFood(String id) async {
  //   try {
  //     return await services.sendHttpRequestTrilok(
  //         url: AppUrls.getNonApproveFood,
  //         method: HttpMethod.get,
  //         id: id
  //     );
  //   } catch (e) {
  //     throw e;
  //   }
  // }

  Future<ResponseType> getDietMealPlanData(String id) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.getDietMealPlanData, method: HttpMethod.get, id: id);
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseType> getWeakDietMeal(String id, MapSS body) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.getWeakDietMealData,
          method: HttpMethod.post,
          id: id,
          body: body);
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseType> getFoodListPlanData(String id, MapSS body) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.getFoodListPlanData,
          method: HttpMethod.post,
          id: id,
          body: body);
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseType> searchMeal(MapSS query) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.searchMealFromNutration,
          method: HttpMethod.get,
          queryParams: query);
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseType> addFoodSuggestion(MapSS body) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.addFoodSuggestion, method: HttpMethod.post, body: body);
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseType> getFoodSuggestion() async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.getFoodSuggestion, method: HttpMethod.get);
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseType> deleteFoodSuggestion(int id) async {
    print("id: $id");
    try {
      final url = "${AppUrls.deleteFoodSuggestion}$id";
      print("url: $url");
      final ResponseType response = await services.sendHttpRequestTrilok(
        url: Uri.parse(url),
        method: HttpMethod.delete,
      );
      print("response delete suggestion: $response");
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
