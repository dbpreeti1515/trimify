import 'package:get/get.dart';

import '../../authentication/controllers/auth_controller.dart';
import '../models/new_user_model.dart' show NewUserModel;
import '../repository/profile_repository.dart' show ProfileRepository;

class ProfileController extends GetxController {
  final Rx<NewUserModel?> newUserData = Rx<NewUserModel?>(null);
  final RxBool newUserLoading = false.obs;
  final RxString newUserErrorMessage = ''.obs;
  ProfileRepository profileRepository = ProfileRepository();
  final authController = AuthController.instance;

  Future<void> getNewUser() async {
    newUserLoading.value = true; // Start loading indicatorl

    
    
    print(
        "-------------*/*********************///8/*////*////*//////////////////*/*/*/*/*/*/**/*");
    newUserData.value = null; // Reset previous user data
    newUserErrorMessage.value = ''; // Clear previous error
    try {
      final response = await profileRepository.getNewUser();
print("ytytytytyty");
      print(response);
      if (response.isNotEmpty) {
        newUserData.value = NewUserModel.fromJson(response);
        authController.authentication();
      }
    } catch (e) {
      newUserErrorMessage.value = '${e.toString()} Please try again later.';
      print('Error getNewUser: $e');
    } finally {
      newUserLoading.value = false; // Stop loading indicator
    }
  }


  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getNewUser() ;
  }
}
