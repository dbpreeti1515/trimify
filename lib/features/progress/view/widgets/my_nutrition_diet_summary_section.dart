import 'package:desa/features/progress/view/widgets/dite_card.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:desa/utils/datePicker/date_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyNutritionDietSummarySection extends StatelessWidget {
  const MyNutritionDietSummarySection({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    Future<void> selectDate(BuildContext context) async {
      final DateTime? pickedDate = await showAppDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2000),
        lastDate: DateTime(2100),
        switchToInputEntryModeIcon: Icon(
          Icons.edit,
          color: AppColor.white,
          size: width * 0.06,
        ),
        switchToCalendarEntryModeIcon: Icon(
          Icons.calendar_today,
          color: AppColor.white,
          size: width * 0.06,
        ),
        builder: (BuildContext context, Widget? child) {
          return Theme(
            data: ThemeData.light().copyWith(
              colorScheme: const ColorScheme.light(
                primary: AppColor.primaryColor1,
                onPrimary: Colors.white,
                onSurface: Colors.black,
              ),
              dialogBackgroundColor: Colors.white,
            ),
            child: child!,
          );
        },
      );

      if (pickedDate != null) {
        // Do something with the selected date
        print("Selected date: ${pickedDate.toLocal()}");
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            MyManropeText(
              text: "Diet Summary",
              color: AppColor.primaryColor2,
              fontWeight: FontWeight.w900,
              fontSize: AppSizer.fontSize16,
            ),
            const Spacer(),
            InkWell(
              onTap: () => selectDate(context),
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColor.cardBackGroundBlueColor,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  children: [
                    SizedBox(width: width * 0.01),
                    SvgPicture.asset(
                      AppSvg.calenderIcon,
                      width: width * 0.045,
                    ),
                    SizedBox(width: width * 0.02),
                    MyManropeText(
                      text: "Select date",
                      color: AppColor.selectDateCalendarFontColor,
                      height: width * 0.004,
                      fontWeight: FontWeight.w700,
                      fontSize: AppSizer.fontSize12,
                    ),
                    SizedBox(width: width * 0.01),
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: height * 0.024),
        const DietCard(
          heading: "Calories Consumed:",
          value: 86,
          color: AppColor.calories,
        ),
        const DietCard(
          heading: "Carbs Consumed:",
          value: 92,
          color: AppColor.cabs,
        ),
        const DietCard(
          heading: "Fat Consumed:",
          value: 75,
          color: AppColor.fat,
        ),
        const DietCard(
          heading: "Protein Consumed:",
          value: 75,
          color: AppColor.primaryColor2,
        ),
      ],
    );
  }
}
