import 'package:desa/utils/routes/app_pages.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/components/textfields/customeTextField.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../controllers/login_screen_controller.dart';

class LoginScreenView extends StatelessWidget {
   LoginScreenView({super.key});
LoginScreenController controller = LoginScreenController();
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Scaffold(
      backgroundColor: AppColor.appBackgroundColor,
      body: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Image.asset(
              'assets/onbordingScreen/Login.png',
              width: width,
              height: height*0.42,
              fit: BoxFit.fill,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: height * 0.1,
              horizontal: width * 0.05,
            ),
            child: Column(
              children: [
                _buildHeaderText(width),
                SizedBox(height: width * 0.07),
                _buildLoginFields(),
                SizedBox(height: width * 0.025),
                _buildForgotPassword(width,context),
                SizedBox(height: width * 0.025),
                CustomeButton(
                  text: 'Login',
                  onPressed: () {
                    context.go(AppRoutes.BOTTOM_NAVIGATION_BAR);
                  },
                ),
              ],
            ),
          ),

        ],
      ),
    );
  }

  // Private method for header text to improve readability
  Widget _buildHeaderText(double width) {
    return Column(
      children: [
        MySofiaSansText(
          text: "Continue your journey".toUpperCase(),
          fontSize: width * 0.1,
          height: width * 0.0027,
          fontWeight: FontWeight.w800,
        ),
        SizedBox(height: width * 0.025),
        MyManropeText(
          text: "Log in to continue your journey towards better health.",
          color: AppColor.primaryColor1,
          height: width * 0.004,
          fontWeight: FontWeight.w700,
          fontSize: width * 0.035,
        ),
      ],
    );
  }

  // Private method for login fields to improve code modularity
  Widget _buildLoginFields() {
    return Column(
      children: [
        MyTextFeild(
          controller: controller.emailController,
          hintText: 'Enter Email',
          validator: 'Email', // Consider adding validation logic
        ),
        const SizedBox(height: 20),
        MyTextFeild(
          controller: controller.passwordController,
          hintText: 'Enter Password',
          validator: 'Password', // Consider adding validation logic
        ),
      ],
    );
  }

  // Private method for Forgot Password text
  Widget _buildForgotPassword(double width,BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        InkWell(
          onTap: () {
            // Get.toNamed(Routes.FORGOT_PASSWORD_SCREEN);
       context.push(AppRoutes.FORGOT_PASSWORD_SCREEN);
          },
          child: MyManropeText(
            text: 'Forgot Password?',
            color: AppColor.primaryColor1,
            fontSize: width * 0.034,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
