import 'package:desa/features/nutrition/models/about_food_model.dart';
import 'package:desa/utils/cards/image_title_card.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/resuableScreenStructure/resuable_screen_structure.dart';
import 'package:flutter/material.dart';

class AboutFoodWidget extends StatelessWidget {
  final String title;
  final List<ImageTitleCardData> items;

  const AboutFoodWidget({
    Key? key,
    required this.title,
    required this.items,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return ReusableScreenStructure(
      title: title,
      backgroundImage: 'assets/backGroundImages/Approved Foods.png',
      bodyContent:
      ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: items.length,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          final item = items[index];
          return ImageTitleCard(
            onTap: item.onTap,
            heading: item.heading,
            svg: item.svg,
            number: item.number,
          );
        },
      ),
    );

    // return Stack(
    //   children: [
    //     Image.asset(
    //       'assets/backGroundImages/Approved Foods.png', // Constant background image path
    //       width: width,
    //       height: height,
    //       fit: BoxFit.cover,
    //     ),
    //
    //     Scaffold(
    //       backgroundColor: Colors.transparent,
    //       appBar: AppBar(
    //         backgroundColor: Colors.transparent,
    //         surfaceTintColor: Colors.transparent,
    //         leading: IconButton(
    //           icon: Icon(
    //             Icons.arrow_back_ios_new,
    //             size: width * 0.04,
    //           ),
    //           onPressed: () {
    //             Navigator.pop(context); // Constant back action
    //           },
    //         ),
    //       ),
    //       body: Column(
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [
    //           Padding(
    //             padding: EdgeInsets.symmetric(
    //               vertical: AppSizer.vertical10,
    //               horizontal: AppSizer.horizontal20,
    //             ),
    //             child: MyManropeText(
    //               text: title,
    //               fontWeight: FontWeight.w900,
    //               fontSize: AppSizer.fontSize22,
    //             ),
    //           ),
    //           Expanded(
    //             child: ListView.builder(
    //               itemCount: items.length,
    //               itemBuilder: (context, index) {
    //                 final item = items[index];
    //                 return ImageTitleCard(
    //                   onTap: item.onTap,
    //                   heading: item.heading,
    //                   svg: item.svg,
    //                   number: item.number,
    //                 );
    //               },
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //   ],
    // );
  }
}

// Helper class to hold data for each item in the list
