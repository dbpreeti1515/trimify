import 'package:desa/utils/constants/app_urls.dart';
import 'package:desa/utils/constants/enum.dart';

import '../../../data/datasources/remote/network_api_service.dart';

class IntroductionRepository {
  NetworkApiServices services = NetworkApiServices();

  // Get Introduction
  Future<ResponseType> introduction(String id) async {
    try {
      final url = await services.buildUri(AppUrls.introduction, null, id: id);
      return await services.sendHttpRequest(
        url: url,
        method: HttpMethod.get,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseType> getIntroductionFromNutrition(String id) async {
    try {
      return await services.sendHttpRequestTrilok(
        url: AppUrls.getIntroductionFromNutrition,
        method: HttpMethod.get,
        id: id
      );
    } catch (e) {
      throw e;
    }
  }

}
