import 'package:desa/features/nutrition/models/food_detail_model.dart';
import 'package:desa/utils/components/appbar/transparent_appBar.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';

class FoodDetailWidget extends StatelessWidget {
  final String title;
  final String description;
  final List<FoodDetailModel> listOfFood;
  final bool isApproved; // Determines if the table shows both columns
  const FoodDetailWidget({
    super.key,
    required this.title,
    required this.description,
    required this.listOfFood,
    this.isApproved = true,
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.appBackgroundColor,
      appBar: const TransparentAppBar(),
      body: SafeArea(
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
                text: title,
                fontSize: AppSizer.fontSize22,
                fontWeight: FontWeight.w900,
              ),
              SizedBox(height: AppSizer.height * 0.01),
              MyManropeText(
                text: description,
                color: AppColor.greyTextColor,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: AppSizer.height * 0.025),
            
              // Custom Table with Borders
              Table(
                border: TableBorder(
                  top: BorderSide(color: AppColor.primaryColor1, width: 1.5),
                  bottom: BorderSide(color: AppColor.primaryColor1, width: 1.5),
                  left: BorderSide(color: AppColor.primaryColor1, width: 1.5),
                  right: BorderSide(color: AppColor.primaryColor1, width: 1.5),
                  horizontalInside: BorderSide(
                    color: AppColor.primaryColor1.withOpacity(0.9),
                    width: 1.5,
                  ),
                  verticalInside: BorderSide(
                    color: AppColor.primaryColor1.withOpacity(0.9),
                    width: 1.5,
                  ),
                ),
                columnWidths:  {
                  0: FlexColumnWidth(1),
                  if (isApproved) 1: FlexColumnWidth(1), // Add column width only if approved
                },
                children: [
                  // Header Row
                  TableRow(
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor1,
                    ),
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: AppSizer.vertical2,horizontal: AppSizer.vertical10),
                        child: isApproved?Center(
                          child: MySofiaSansText(
                            text: 'Name',
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: AppSizer.fontSize14,
            
                          ),
                        ): Align(
                          alignment: Alignment.centerLeft,
                          child: MySofiaSansText(
                            text: 'Name',
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: AppSizer.fontSize14,
                          ),
                        ),
                      ),
                      if (isApproved)
                        Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: AppSizer.vertical2),
                            child: MySofiaSansText(
                              text: 'Quantity',
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: AppSizer.fontSize14,
                            ),
                          ),
                        ),
                    ],
                  ),
                  // Data Rows
                  ...listOfFood.map((food) {
                    return TableRow(
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor4.withOpacity(0.6),
                      ),
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: AppSizer.vertical6,horizontal: AppSizer.horizontal20),
                          child: isApproved
                              ? Center(
                            child: MyManropeText(
                              text: food.name,
                              color: AppColor.primaryColor5,
                              fontSize: AppSizer.fontSize12,
                            ),
                          )
                              : Align(
                            alignment: Alignment.centerLeft,
                            child: MyManropeText(
                              text: food.name,
                              color: AppColor.primaryColor5,
                              fontSize: AppSizer.fontSize12,
                            ),
                          ),
                        ),
                        if (isApproved)
                          Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: AppSizer.vertical6),
                              child: MyManropeText(
                                text: food.quantity ?? '',
                                color: AppColor.primaryColor5,
                                fontSize: AppSizer.fontSize12,
                              ),
                            ),
                          ),
                      ],
                    );
                  }).toList(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
