import 'package:desa/features/profile/controllers/change_password_controller.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/textfields/customeTextField.dart';
import 'package:desa/utils/components/widgets/forgot_password_widget.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/resuableScreenStructure/resuable_screen_structure.dart';
import 'package:desa/utils/validators/validators.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ChangePasswordController());
    return ReusableScreenStructure(
        title: 'Change Password',
        description: 'Secure your account by updating your password regularly.',
        bodyContent: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Form(
              key: controller.changepasswordFromKey,
              child: Column(
                children: [
                  NewMyTextFeild(
                    hintText: 'Enter Old Password',
                    controller: controller.oldPassword,
                    validator: Validator.validatePassword,
                    isPasswordField: true,
                  ),
                  SizedBox(
                    height: AppSizer.height * 0.02,
                  ),
                  NewMyTextFeild(
                    hintText: 'Enter New Password',
                    controller: controller.newPassword,
                    validator: Validator.validatePassword,
                    isPasswordField: true,
                  ),
                  SizedBox(
                    height: AppSizer.height * 0.02,
                  ),
                  NewMyTextFeild(
                    hintText: 'Confirm New Password',
                    controller: controller.confrimPassword,
                    isPasswordField: true,
                    validator: (value) {
                      return Validator.validateConfirmPassword(
                        value: value,
                        valController: controller.newPassword.text,
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(
              height: AppSizer.height * 0.01,
            ),
            const ForgotPasswordWidget(),
            SizedBox(
              height: AppSizer.height * 0.02,
            ),
            CustomeButton(
              text: 'Update Password',
              onPressed: () => controller.changePassword(context),
              horizontalPadding: AppSizer.width * 0.08,
            )
          ],
        ));

    //   Stack(
    //   children: [
    //     Image.asset(
    //       'assets/backGroundImages/profile_inner_screen.png',
    //       width: AppSizer.width,
    //       height: AppSizer.height,
    //     ),
    //     SafeArea(
    //       child: Scaffold(
    //         backgroundColor: Colors.transparent,
    //         appBar: const TransparentAppBar(),
    //         body: Padding(
    //           padding: EdgeInsets.symmetric(
    //             vertical: AppSizer.vertical6,
    //             horizontal: AppSizer.horizontal20,
    //           ),
    //           child: Column(
    //             crossAxisAlignment: CrossAxisAlignment.start,
    //             children: [
    //               // Title and Description
    //               MyManropeText(
    //                 text: "Change Password",
    //                 fontSize: AppSizer.fontSize22,
    //                 fontWeight: FontWeight.w900,
    //               ),
    //               SizedBox(height: AppSizer.height * 0.01),
    //               MyManropeText(
    //                 text:
    //                     "Secure your account by updating your password regularly.",
    //                 color: AppColor.greyTextColor,
    //                 fontWeight: FontWeight.w600,
    //               ),
    //               SizedBox(height: AppSizer.height * 0.025),
    //
    //               // Custom Table with Borders
    //             ],
    //           ),
    //         ),
    //       ),
    //     ),
    //   ],
    // );
  }
}
