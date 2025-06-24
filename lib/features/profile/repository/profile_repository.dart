import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/utils/constants/app_urls.dart';
import 'package:desa/utils/constants/enum.dart';

class ProfileRepository {
  NetworkApiServices services = NetworkApiServices();

  Future<ResponseType> getFAQ(MapSS body) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getFAQ,
        method: HttpMethod.get,
      );
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> fetchPaymentHistory() async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getPaymentHistory,
        method: HttpMethod.get,
      );
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> getSubscription() async {
    try {
      return await services.sendHttpRequestTrilok(
        url: AppUrls.getSubscription,
        method: HttpMethod.get,
      );
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> getSubscriptionForUser() async {
    try {
      return await services.sendHttpRequestTrilok(
        url: AppUrls.getSubscriptionPlanForUser,
        method: HttpMethod.get,
      );
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> getPages(MapSS body) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.getPages,
        method: HttpMethod.get,
      );
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> getNewUser() async {
    try {
      return await services.sendHttpRequestTrilok(
        url: AppUrls.getNewUser,
        method: HttpMethod.get,
      );
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> updateTargetWeight(MapSS body) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.updateTargetWeight, method: HttpMethod.put, body: body);
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseType> updateCurrentHeightAndWeight(MapSS body) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.updateCurrentWeightAndHeight,
          method: HttpMethod.put,
          body: body);
    } catch (e) {
      throw e;
    }
  }
  Future<ResponseType> updateUserInfo(MapSS body) async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.updateUserInfo,
          method: HttpMethod.put,
          body: body);
    } catch (e) {
      throw e;
    }
  }
  Future<ResponseType> fetchWhiteListingCategory() async {
    try {
      return await services.sendHttpRequestTrilok(
          url: AppUrls.whiteListingCategory,
          method: HttpMethod.get,
          );
    } catch (e) {
      throw e;
    }
  }

// Future<ResponseType> getUser() async {
//   try {
//     return await services.sendHttpRequest(
//       url: AppUrls.getUser,
//       method: HttpMethod.get,
//       // useHeaders: true,
//     );
//   } catch (e) {
//     throw e;
//   }
// }
//
// Future<ResponseType> updateProfile(MapSS data) async {
//   try {
//     return await services.sendHttpRequest(
//       url: ApiUrls.updateProfile,
//       method: HttpMethod.post,
//       body: data,
//       useHeaders: true,
//     );
//   } catch (e) {
//     throw e;
//   }
// }
//
// Future<ResponseType> changePassword(MapSS data) async {
//   try {
//     return await services.sendHttpRequest(
//       url: ApiUrls.updatePassword,
//       method: HttpMethod.post,
//       body: data,
//       useHeaders: true,
//     );
//   } catch (e) {
//     throw e;
//   }
// }
//
// Future<ResponseType> signOut(MapSS body) async {
//   try {
//     return await services.sendHttpRequest(
//         url: ApiUrls.signOut,
//         method: HttpMethod.post,
//         useHeaders: true,
//         body: body);
//   } catch (e) {
//     throw e;
//   }
// }

//
// Future getTermsAndCondationOrPrivacyPolicy() async {
//   try {
//     return await services.sendHttpRequest(
//       url: ApiUrls.getTermAndPrivacy,
//       method: HttpMethod.get,
//     );
//   } catch (e) {
//     throw e;
//   }
// }

//
// Future getHelpAndSupport() async {
//   try {
//     return await services.sendHttpRequest(
//       url: ApiUrls.gethelpNAdSupport,
//       method: HttpMethod.get,
//     );
//   } catch (e) {
//     throw e;
//   }
// }
//
// Future deleteProfileImage() async {
//   try {
//     return await services.sendHttpRequest(
//         url: ApiUrls.deleteProfile, method: HttpMethod.get, useHeaders: true);
//   } catch (e) {
//     throw e;
//   }
// }
//
// Future getHelpAndSupportAndPrivacy() async {
//   try {
//     return await services.sendHttpRequest(
//         url: ApiUrls.getHelpAndSupportAndPrivacy,
//         method: HttpMethod.get,
//         useHeaders: true);
//   } catch (e) {
//     throw e;
//   }
// }
//
// Future getHelpAndSupportAndPrivacyAdmin() async {
//   try {
//     return await services.sendHttpRequest(
//       url: ApiUrls.getHelpAndSupportAndPrivacyAdmin,
//       method: HttpMethod.get,
//     );
//   } catch (e) {
//     throw e;
//   }
// }
}
