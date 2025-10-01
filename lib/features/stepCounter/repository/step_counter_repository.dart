import 'package:desa/utils/constants/app_urls.dart';
import 'package:desa/utils/constants/enum.dart';
import '../../../data/datasources/remote/network_api_service.dart';

class StepCounterRepository {
  NetworkApiServices services = NetworkApiServices();

  // Fetch Weight Summary
  Future<ResponseType> getStepsForDate(MapSS queryParams) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getSteps,
        method: HttpMethod.get,
        queryParams: queryParams,
      );
    } catch (e) {
      rethrow;
    }
  }
  Future<ResponseType> getGraphData(MapSS queryParams) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getGraphData,
        method: HttpMethod.get,
        queryParams: queryParams,
      );
    } catch (e) {
      rethrow;
    }
  }



  Future<ResponseType> sendSteps(MapSS body) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.addSteps,
        method: HttpMethod.post,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }

}
