import 'package:desa/features/progress/view/widgets/dite_card.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_strings.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:desa/utils/datePicker/date_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class MyNutritionDiaryScreen extends StatelessWidget {
  const MyNutritionDiaryScreen({super.key});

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

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            size: width * 0.045,
          ),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizer.horizontal15,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MySofiaSansText(
                text: AppStrings.myNutritionDiaryHeading,
                fontSize: AppSizer.fontSize30,
                fontWeight: FontWeight.w800,
              ),
              SizedBox(height: height * 0.01),
              MyManropeText(
                text: AppStrings.myNutritionDiarySubheading,
                color: AppColor.bodyTextColor,
                height: width * 0.004,
                fontWeight: FontWeight.w700,
                fontSize: AppSizer.fontSize12,
              ),
              SizedBox(height: height * 0.04),
              buildHeading("Search Your Meals"),
              SizedBox(height: height * 0.01),
              MyManropeText(
                text:
                    "Find the foods you’ve eaten to log them into your diary.",
                color: AppColor.bodyTextColor,
                height: width * 0.004,
                fontWeight: FontWeight.w700,
                fontSize: AppSizer.fontSize12,
              ),
              SizedBox(height: height * 0.04),
              buildHeading("Consumed Food"),
              SizedBox(height: height * 0.02),
              Container(
                width: width,
                padding: EdgeInsets.symmetric(
                  vertical: AppSizer.vertical10,
                  horizontal: width * 0.16,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                      color: const Color.fromARGB(255, 228, 98, 111),
                      width: 1.6),
                  borderRadius: BorderRadius.circular(8),
                  color: const Color(0xFFFFDFE2),
                ),
                child: Column(
                  children: [
                    SvgPicture.asset(AppSvg.packetFood),
                    SizedBox(height: height * 0.012),
                    MyManropeText(
                      text: "No Meals Logged Yet \nTime to Fuel Your Body!",
                      color: AppColor.primaryColor1,
                      height: width * 0.0044,
                      fontWeight: FontWeight.w900,
                      fontSize: AppSizer.fontSize15,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.04),
              Row(
                children: [
                  buildHeading("Diet Summary"),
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
            ],
          ),
        ),
      ),
    );
  }

  Widget buildHeading(String text) {
    return MyManropeText(
      text: text,
      color: AppColor.primaryColor2,
      fontWeight: FontWeight.w900,
      fontSize: AppSizer.fontSize16,
    );
  }
}


//        RecipeCard(
//                 title: "Chicken Fry",
//                 imageUrl: "",
//                 description:
//                     '''Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.

// Why do we use it?
// It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for 'lorem ipsum' will uncover many web sites still in their infancy. Various versions have evolved over the years, sometimes by accident, sometimes on purpose (injected humour and the like).


// Where does it come from?
// Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of classical Latin literature from 45 BC, making it over 2000 years old. Richard McClintock, a Latin professor at Hampden-Sydney College in Virginia, looked up one of the more obscure Latin words, consectetur, from a Lorem Ipsum passage, and going through the cites of the word in classical literature, discovered the undoubtable source. Lorem Ipsum comes from sections 1.10.32 and 1.10.33 of "de Finibus Bonorum et Malorum" (The Extremes of Good and Evil) by Cicero, written in 45 BC. This book is a treatise on the theory of ethics, very popular during the Renaissance. The first line of Lorem Ipsum, "Lorem ipsum dolor sit amet..", comes from a line in section 1.10.32.

// The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum" by Cicero are also reproduced in their exact original form, accompanied by English versions from the 1914 translation by H. Rackham.

// Where can I get some?
// There are many variations ofred alteration in some form, by injected humour, or randomised words which don't look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn't anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet. It uses a dictionary of over 200 Latin words, combined with a handful of model sentence structures, to generate Lorem Ipsum which looks reasonable. The generated Lorem Ipsum is therefore always free from repetition, injected humour, or non-characteristic words etc.''',
//                 protein: "10g",
//                 fats: "18g",
//                 carbs: "20g",
//                 calories: "250 kcal",
//               ),