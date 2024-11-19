import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/resuable_box_decoration.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../utils/components/appbar/transparent_appBar.dart';

class DiscoverMoreScreen extends StatelessWidget {
  const DiscoverMoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.appBackgroundColor,
        appBar: const TransparentAppBar(),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: AppSizer.vertical6,
              horizontal: AppSizer.horizontal20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and Description
                MyManropeText(
                  text: "Nutrition Insights",
                  fontSize: AppSizer.fontSize22,
                  fontWeight: FontWeight.w900,
                ),
                SizedBox(height: AppSizer.height * 0.01),
                MyManropeText(
                  text: "Tips and insights for a balanced diet",
                  color: AppColor.greyTextColor,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: AppSizer.height * 0.025),

                ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: (){
                        context.push(AppRoutes.NUTRITION_INSIGHTS_DETAIL_SCREEN);
                      },
                      child: Container(
                        margin:
                            EdgeInsets.symmetric(vertical: AppSizer.vertical5),
                        decoration: ReusableDecoration.reusableBoxDecoration(
                            context: context),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                                borderRadius: BorderRadius.only(
                                    topLeft:
                                        Radius.circular(AppSizer.width * 0.025),
                                    topRight:
                                        Radius.circular(AppSizer.width * 0.025)),
                                child: Image.asset(
                                  'assets/tempicons/image2.png',
                                  height: AppSizer.height * 0.19,
                                  width: AppSizer.width,
                                )),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: AppSizer.vertical8,
                                  horizontal: AppSizer.horizontal10),
                              child: Container(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    MySofiaSansText(
                                      text: 'Superfoods for Super You',
                                      fontSize: AppSizer.width * 0.04,
                                    ),
                                    SizedBox(height: AppSizer.height*0.003,),
                                    MyManropeText(
                                      text:
                                          'Boost your energy and health with these nutrient-packed superfoods.',
                                      fontSize: AppSizer.width * 0.03,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    SizedBox(height: AppSizer.height*0.01,),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.calendar_month,
                                          size: AppSizer.width * 0.05,
                                        ),
                                        SizedBox(width: AppSizer.width * 0.02),
                                        MyManropeText(
                                          text: 'July 10, 1992',
                                          fontSize: AppSizer.width * 0.03,
                                          fontWeight: FontWeight.w400,
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                )
                // Custom Table with Borders
              ],
            ),
          ),
        ),
      ),
    );
  }
}
