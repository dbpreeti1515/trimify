import 'package:desa/features/authentication/signUp/controller/sign_up_controller.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/components/textfields/customeTextField.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalDetailsScreen extends StatelessWidget {
  PersonalDetailsScreen({super.key});

  final controller = Get.find<SignUpController>();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppColor.cardBackGroundBlueColor,
          appBar: AppBar(
            backgroundColor: AppColor.cardBackGroundBlueColor,
            leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back_ios,
                color: AppColor.primaryColor1,
                size: width * 0.05,
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: AppSizer.vertical10,
                horizontal: AppSizer.horizontal20,
              ),
              child:
              Column(
                children: [
                  // Header Text
                  _buildHeaderText(width),
                  SizedBox(height: height * 0.03),

                  // Form Fields
                  Form(
                    key: formKey,
                    child: Column(
                      children: [
                        MyTextFeild(
                          controller: controller.firstNameController,
                          hintText: 'First Name',
                          validator: 'Name',
                        ),
                        SizedBox(height: height * 0.02),
                        MyTextFeild(
                          controller: controller.lastNameController,
                          hintText: 'Last Name',
                          validator: 'LastName',
                        ),
                        SizedBox(height: height * 0.02),
                        MyTextFeild(
                          controller: controller.emailController,
                          hintText: 'Enter your email',
                          validator: 'Email',
                          keyboardType: TextInputType.emailAddress,
                        ),
                        SizedBox(height: height * 0.02),
                        MyTextFeild(
                          controller: controller.phoneController,
                          hintText: 'Phone number',
                          validator: 'Phone',
                          keyboardType: TextInputType.phone,

                        ),
                        SizedBox(height: height * 0.02),
                        MyTextFeild(
                          controller: controller.passwordController,
                          hintText: 'Password',
                          validator: 'Password',
                          keyboardType: TextInputType.visiblePassword,
                        ),
                        SizedBox(height: height * 0.02),
                        MyTextFeild(
                          controller: controller.confirmPasswordController,
                          hintText: 'Confirm Password',
                          validator: 'ConfirmPassword1',
                          confirmPasswordController:
                              controller.passwordController,
                              keyboardType: TextInputType.visiblePassword,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: height * 0.015),

                  // Button
                  CustomeButton(
                    horizontalPadding: width * 0.3,
                    text: 'Choose Your Plan',
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        print(controller.firstNameController.text);
                        print(controller.lastNameController.text);
                        print(controller.emailController.text);
                        print(controller.phoneController.text);
                        print(controller.passwordController.text);
                        print(controller.confirmPasswordController.text);
                        // context.push(AppRoutes.SUBASCRIPTION_SCREEN);

                        controller.signUp(context);
                      }

                      // context.push(AppRoutes.SUBASCRIPTION_SCREEN);
                      // Handle button press logic
                      // controller.registerUser();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        Obx(() {
          if (controller.signUpLoading.value) {
            return Container(
              height: height,
              width: width,
              color: Colors.black26,
              child: const Center(
                child: CircularProgressIndicator(
                  color: AppColor.primaryColor1,
                ),
              ),
            );
          }
          return const SizedBox();
        })
      ],
    );
  }

  // Header Text Widget
  Widget _buildHeaderText(double width) {
    return Column(
      children: [
        MySofiaSansText(
          text: "Provide Your Personal Details".toUpperCase(),
          fontSize: width * 0.07,
          height: width * 0.0027,
          fontWeight: FontWeight.w800,
          maxLines: 4,
        ),
        SizedBox(height: width * 0.015),
        MyManropeText(
          text: "For a better experience, please provide your details.",
          color: AppColor.primaryColor1,
          height: width * 0.004,
          fontWeight: FontWeight.w700,
          fontSize: width * 0.035,
        ),
      ],
    );
  }
}
