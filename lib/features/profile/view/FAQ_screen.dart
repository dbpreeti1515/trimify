import 'package:desa/features/profile/controllers/FAQ_controller.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/resuableScreenStructure/resuable_screen_structure.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FaqScreen extends StatelessWidget {
  FaqScreen({super.key});
  FAQScreenController controller = Get.put(FAQScreenController());
  @override
  Widget build(BuildContext context) {
    return ReusableScreenStructure(
      title: 'Frequently Asked Questions',
      description: 'Quick answers to common questions.',
      bodyContent: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.expandedTile.length,
        itemBuilder: (context, index) {
          return Obx(
            () => FAQContainer(
              AppSizer.width,
              AppSizer.height,
              index,
            ),
          );
        },
      ),
    );
  }

  Widget FAQContainer(double width, double height, int index) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: height * 0.01),
      child: Column(
        children: [
          Container(
            height: height * 0.06,
            width: width,
            child: Center(
                child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: width * 0.02),
                  child: SizedBox(
                    width: width * 0.75,
                    child: MyManropeText(
                      text: 'Lorem ipsum dolor sit amet consectetur.',
                      color: AppColor.primaryColor2,
                      fontWeight: FontWeight.w900,
                      fontSize: width * 0.034,
                      maxLines: 1,
                    ),
                  ),
                ),
                IconButton(
                    onPressed: () {
                      controller.toggleTile(index);
                    },
                    icon: controller.expandedTile.value[index]
                        ? Icon(Icons.keyboard_arrow_up)
                        : Icon(Icons.keyboard_arrow_down))
              ],
            )),
            decoration: BoxDecoration(
                color: AppColor.primaryColor2.withOpacity(0.05),
                border: Border(
                    bottom: BorderSide(
                        color: AppColor.primaryColor1, width: width * 0.005))),
          ),
          controller.expandedTile.value[index]
              ? Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: width * 0.03, vertical: height * 0.01),
                  child: MyManropeText(
                    text:
                        'Stang collects user data, including personal information, to provide and improve our services.',
                    color: AppColor.primaryColor1,
                    textAlign: TextAlign.start,
                    fontSize: width * 0.034,
                    fontWeight: FontWeight.w500,
                  ),
                )
              : SizedBox()
        ],
      ),
    );
  }
}
