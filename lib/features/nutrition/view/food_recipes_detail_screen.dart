import 'package:desa/utils/components/appbar/transparent_appBar.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/resuable_box_decoration.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FoodRecipesDetailScreen extends StatelessWidget {
  const FoodRecipesDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;
    final gridData = [
      {'title': 'Calories', 'value': '250 kcal'},
      {'title': 'Fat', 'value': '10 g'},
      {'title': 'Protein', 'value': '30 g'},
      {'title': 'Carbs', 'value': '50 g'},
    ];
    final List<String> recipeIngredients = [
      '½ cup rolled oats',
      '1 cup almond milk (or any milk of choice)',
      '½ cup mixed berries (blueberries, strawberries, raspberries)',
      '1 tsp chia seeds',
      '1 tsp honey or maple syrup (optional for sweetness)',
    ];
    final List<Map<String, String>> instructions = [
      {
        'title': 'Cook the Oats:',
        'description':
            'In a small saucepan, bring almond milk to a boil. Add the rolled oats and reduce the heat to simmer. Cook for about 5 minutes, stirring occasionally until the oats have absorbed the milk and have a creamy consistency.',
      },
      {
        'title': 'Add the Berries:',
        'description':
            'Once the oats are cooked, stir in the mixed berries. You can also save some to top the oatmeal once served.',
      },
      {
        'title': 'Top and Serve:',
        'description':
            'Pour the oatmeal into a bowl. Sprinkle chia seeds on top and drizzle with honey or maple syrup if desired. Enjoy your nutritious breakfast!',
      },
    ];

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.appBackgroundColor,
        // appBar: TransparentAppBar(),
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/tempicons/Frame 427323274.png',
                    height: AppSizer.height * 0.3,
                    width: AppSizer.width,
                    fit: BoxFit.fill,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: AppSizer.horizontal20,
                        vertical: AppSizer.vertical15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyManropeText(
                          text: 'Oatmeal with Berries',
                          color: AppColor.primaryColor2,
                          fontSize: AppSizer.fontSize18,
                        ),
                        SizedBox(
                          height: height * 0.01,
                        ),
                        MyManropeText(
                          text:
                              'A hearty bowl of oats topped with fresh berries and a drizzle of honey.',
                          color: AppColor.greyTextColor,
                          fontSize: AppSizer.fontSize12,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(
                          height: height * 0.01,
                        ),
                        Divider(),
                        SizedBox(
                          height: height * 0.01,
                        ),
                        MyManropeText(
                          text: 'Nutritional Information (per serving)',
                          color: AppColor.primaryColor2,
                          fontSize: AppSizer.fontSize18,
                        ),
                        SizedBox(
                          height: height * 0.015,
                        ),
                        GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: width * 0.05,
                            mainAxisSpacing: height * 0.02,
                            childAspectRatio: width / (height * 0.135),
                          ),
                          itemCount: 4,
                          itemBuilder: (context, index) {
                            final item = gridData[
                                index]; // Get the data for the current grid item
        
                            return Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: AppSizer.horizontal10),
                              decoration:
                                  ReusableDecoration.reusableBoxDecoration(
                                      context: context,
                                      color: AppColor.cardBackGroundBlueColor2),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  MyManropeText(
                                    text: "${item['title']!}:",
                                    // Title (e.g., Calories, Fat)
                                    color: AppColor.greyTextColor,
                                    fontWeight: FontWeight.w800,
                                  ),
                                  SizedBox(
                                    width: width * 0.01,
                                  ),
                                  MyManropeText(
                                    text: item['value']!,
                                    // Value (e.g., 250 kcal, 10 g)
                                    color: AppColor.greyTextColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        SizedBox(
                          height: height * 0.01,
                        ),
                        Divider(),
                        SizedBox(
                          height: height * 0.015,
                        ),
                        MyManropeText(
                          text: 'Instructions:',
                          color: AppColor.primaryColor2,
                          fontSize: AppSizer.fontSize18,
                        ),
                        SizedBox(
                          height: height * 0.01,
                        ),
                        ListView.builder(
                          itemCount: 5,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: AppSizer.horizontal10,
                                  vertical: AppSizer.vertical1),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  MyManropeText(
                                    text: "${(index + 1).toString()}.",
                                    fontSize: AppSizer.fontSize15,
                                    color: AppColor.greyTextColor,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  SizedBox(
                                    width: width * 0.025,
                                  ),
                                  SizedBox(
                                    width: width * 0.78,
                                    child: MyManropeText(
                                      text: recipeIngredients[index],
                                      fontSize: AppSizer.fontSize15,
                                      color: AppColor.greyTextColor,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        SizedBox(
                          height: height * 0.01,
                        ),
                        Divider(),
                        SizedBox(
                          height: height * 0.015,
                        ),
                        MyManropeText(
                          text: 'Instructions:',
                          color: AppColor.primaryColor2,
                          fontSize: AppSizer.fontSize18,
                        ),
                        SizedBox(
                          height: height * 0.01,
                        ),
                        ListView.builder(
                          itemCount: instructions.length,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final item = instructions[index];
        
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: AppSizer.horizontal10,
                                  vertical: AppSizer.vertical1),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  MyManropeText(
                                    text: "${(index + 1).toString()}.",
                                    fontSize: AppSizer.fontSize15,
                                    color: AppColor.greyTextColor,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  SizedBox(
                                    width: width * 0.025,
                                  ),
                                  SizedBox(
                                    width: width * 0.78,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        MyManropeText(
                                          text: item['title']!,
                                          fontSize: AppSizer.fontSize15,
                                          color: AppColor.greyTextColor,
                                          fontWeight: FontWeight.w700,
                                        ),
                                        MyManropeText(
                                          text: item['description']!,
                                          fontSize: AppSizer.fontSize15,
                                          color: AppColor.greyTextColor,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
            Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: AppSizer.vertical5,
                      horizontal: AppSizer.horizontal10),
                  child: IconButton(
                      onPressed: () {
                        context.pop();
                      },
                      icon: Icon(
                        Icons.arrow_back_ios,
                        size: width * 0.05,
                      )),
                ))
          ],
        ),
      ),
    );
  }
}
