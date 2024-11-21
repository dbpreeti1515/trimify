import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/utils/constants/app_urls.dart';
import 'package:desa/utils/constants/enum.dart';

class HomeRepository {
  NetworkApiServices services = NetworkApiServices();

  Future<ResponseType> getBlogsList(MapSS body) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getBlogCategory,
        method: HttpMethod.get,
      );
    } catch (e) {
      throw e;
    }
  }

  // Future<ResponseType> getPages(MapSS body) async {
  //   try {
  //     return await services.sendHttpRequest(
  //       url: AppUrls.getPages,
  //       method: HttpMethod.get,
  //     );
  //   } catch (e) {
  //     throw e;
  //   }
  // }

}