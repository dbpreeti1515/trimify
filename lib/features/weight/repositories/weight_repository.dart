import 'package:desa/utils/constants/app_urls.dart';
import 'package:desa/utils/constants/enum.dart';

import '../../../data/datasources/remote/network_api_service.dart';

class WeightRepository {
  NetworkApiServices services = NetworkApiServices();

  // Fetch Weight Summary
  Future<ResponseType> weightSummary() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.weightWeekSummary,
        method: HttpMethod.get,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Record Water Intake
  Future<ResponseType> recordWeight(MapSS body) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.recordWeight,
        method: HttpMethod.post,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Fetch Water Intake of Day
  Future<ResponseType> waterIntake() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.waterIntake,
        method: HttpMethod.get,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Fetch Water Intake for a week Graphical
  Future<ResponseType> weightSummaryGraph(MapSS body) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.weightSummaryGraph,
        method: HttpMethod.post,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }
}
