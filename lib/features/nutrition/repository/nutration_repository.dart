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
      throw e;
    }
  }

  Future<ResponseType> getNutritionProgram(String id) async {
    try {
      return await services.sendHttpRequestTrilok(
        url: AppUrls.getNutritionProgram,
        method: HttpMethod.get,
        id: id

      );
    } catch (e) {
      throw e;
    }
  }



}