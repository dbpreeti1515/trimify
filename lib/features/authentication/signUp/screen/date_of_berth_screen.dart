import 'package:desa/features/authentication/signUp/controller/sign_up_controller.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:scroll_date_picker/scroll_date_picker.dart';

class DateOfBirthScreen extends StatefulWidget {
  @override
  _DateOfBirthScreenState createState() => _DateOfBirthScreenState();
}

class _DateOfBirthScreenState extends State<DateOfBirthScreen> {
  // DateTime _selectedDate = DateTime.now().subtract(Duration(days: 365 * 10));
  late DateTime _selectedDate;
  final controller = Get.find<SignUpController>();

  @override
  void initState() {
    super.initState();
    final maxYear = DateTime.now().year - 10;
    _selectedDate = DateTime(maxYear, 1, 1); // Start from Jan of that year
  }

  // final controller = Get.find<SignUpController>();

  @override
  Widget build(BuildContext context) {
    final maxYear = DateTime.now().year - 10;

    final media = MediaQuery.of(context);
    final width = media.size.width;
    final height = media.size.height;

    return Scaffold(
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
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: MyManropeText(
                text: "What’s your date of birth?",
                fontSize: width * 0.052,
              ),
            ),
            SizedBox(height: media.size.height * 0.06),
            SizedBox(
              height: media.size.height * 0.3,
              child: ScrollDatePicker(
                selectedDate: _selectedDate,
                locale: Locale('en'),
                maximumDate:
                    DateTime(maxYear, 12, 31), // End of the 10-years-ago year
                // maximumDate: DateTime.now()
                //     .subtract(Duration(days: 365 * 10)), // Set to 10 years ago
                minimumDate: DateTime(1900),
                onDateTimeChanged: (DateTime value) {
                  setState(() {
                    _selectedDate = value;
                    controller.selectDateOfBirth(value.toString());
                  });
                },
                options: DatePickerOptions(
                  backgroundColor: AppColor.cardBackGroundBlueColor,
                  diameterRatio: 0.8,
                  perspective: 0.0001,
                  isLoop: false,
                ),
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(height: media.size.height * 0.1),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Image.asset(
                      "assets/signUpAssect/DOB/DOB.png",
                      width: width * 0.5,
                      height: height * 0.22,
                    ),
                  ),
                  SizedBox(height: media.size.height * 0.02),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: CustomeButton(
                      text: "Next",
                      onPressed: () {
                        print(controller.selectedDateOfBirth.value);
                        context.push(AppRoutes.HEIGHT_AND_WEIGHT_SCREEN);
                      },
                      horizontalPadding: width * 0.425,
                    ),
                  ),
                  SizedBox(
                    height: height * 0.025,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
