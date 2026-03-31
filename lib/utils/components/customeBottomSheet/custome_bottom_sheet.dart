import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'
    show LengthLimitingTextInputFormatter, FilteringTextInputFormatter;

class AddMealBottomSheet extends StatefulWidget {
  final List<String> mealTypes;
  final List<String>? quantities;
  final int initialServings;
  final Function(String) onMealTypeSelected;
  final Function(String) onQuantitySelected;
  final Function(int) onServingsChanged;
  final Function() onTap;

  // Optional selected values
  final String? selectedMealType;
  final String? selectedQuantity;
  final int? selectedServings;

  const AddMealBottomSheet({
    Key? key,
    required this.mealTypes,
     this.quantities,
    required this.initialServings,
    required this.onMealTypeSelected,
    required this.onQuantitySelected,
    required this.onServingsChanged,
    required this.onTap,
    this.selectedMealType,
    this.selectedQuantity,
    this.selectedServings,
  }) : super(key: key);

  @override
  _AddMealBottomSheetState createState() => _AddMealBottomSheetState();
}

class _AddMealBottomSheetState extends State<AddMealBottomSheet> {
  late String _selectedMealType;
  late String _selectedQuantity;
  late int _numberOfServings;
  late TextEditingController _customQuantityController;

  @override
  void initState() {
    super.initState();
    _selectedMealType = widget.selectedMealType ?? '';
    _selectedQuantity = widget.selectedQuantity ?? '';
    _numberOfServings = widget.selectedServings ?? widget.initialServings;
    _customQuantityController = TextEditingController();
    _customQuantityFocusNode = FocusNode();

  }

  @override
  void dispose() {
    _customQuantityController.dispose();
    super.dispose();
  }
  late FocusNode _customQuantityFocusNode;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Meal Type Selection
              MyManropeText(
                text: 'Meal Type:',
                color: AppColor.primaryColor2,
                fontWeight: FontWeight.w700,
                fontSize: AppSizer.fontSize14,
              ),

          SizedBox(height: height * 0.02),
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: widget.mealTypes.map((meal) {
              bool isSelected = _selectedMealType == meal;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedMealType = meal;
                  });
                  widget.onMealTypeSelected(meal);
                },
                child: CommonTagWidget(
                  text: meal,
                  isSelected: isSelected,
                ),
              );
            }).toList(),
          ),

          SizedBox(height: height * 0.02),

          // Quantity Selection


          if(widget.quantities?.isNotEmpty?? false)...[
          MyManropeText(
            text: 'Add Qty:',
            color: AppColor.primaryColor2,
            fontWeight: FontWeight.w700,
            fontSize: AppSizer.fontSize14,
          ),

          SizedBox(height: height * 0.02),
          Container(
            // color: Colors.red,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 3,
                  runSpacing: 7.0,
                  children: widget.quantities!.map((quantity) {
                    bool isSelected = _selectedQuantity == quantity;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedQuantity = quantity;
                          _customQuantityFocusNode.unfocus();

                          _customQuantityController
                              .clear(); // Clear custom quantity when selecting from the list
                        });
                        widget.onQuantitySelected(quantity);
                      },
                      child: CommonTagWidget(
                        text: quantity,
                        isSelected: isSelected,
                      ),
                    );
                  }).toList(),
                ),
                // Custom Quantity Field
                SizedBox(width: width * 0.012), // Space between quantity options and custom input
                Container(
                  width: width * 0.19,
                  height: height * 0.037,
                  child: TextField(
                    controller: _customQuantityController,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.right,
                    cursorColor: AppColor.primaryColor5, // <--- ADD THIS LINE with your desired color
                    focusNode: _customQuantityFocusNode,

                    // <--- ADD THIS LINE
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(4),
                      // Allows a maximum of 5 characters
                      FilteringTextInputFormatter.digitsOnly,
                      // Ensures only digits can be entered (optional, but good for number input)
                    ],
                    style: TextStyle(
                      // <--- THIS CONTROLS THE INPUT FIELD'S TEXT STYLE
                      fontSize: width * 0.035,
                      // Applied the same font size here
                      fontWeight: FontWeight.w500,
                      color: AppColor.primaryColor1,
                    ),
                    decoration: InputDecoration(

                      hintText: "Other",
                      hintStyle: TextStyle(fontSize: width * 0.033,fontWeight: FontWeight.w600, color: AppColor.primaryColor1),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: width * 0.02),
                      filled: true,
                      fillColor: Colors.white,
                      suffix: _customQuantityController.text.isNotEmpty
                          ?   MyManropeText(
                        text: "g",
                        fontSize: width * 0.035,
                        fontWeight: FontWeight.w600,
                        color: AppColor.primaryColor1,
                      )
                          : const SizedBox(),
                      // Background color based on TextField's 'isSelected' (focus)
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(width * 0.1),
                        borderSide:
                            const BorderSide(color: AppColor.primaryColor5, width: 1),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(width * 0.1),
                        borderSide:
                            const BorderSide(color: AppColor.primaryColor5, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(width * 0.1),
                        // When focused, it's 'selected', so its border color should match the selected tag's color
                        borderSide:
                            const BorderSide(color: AppColor.primaryColor5, width: 1),
                      ),
                    ),
                    onChanged: (value) {
                      // Optionally handle custom quantity change

                      setState(() {
                        _selectedQuantity = value;
                      });
                      widget.onQuantitySelected(value);
                    },
                  ),
                )
                // Container(
                //   width: width * 0.15,
                //   height: height * 0.035,
                //
                //
                //   child: TextField(
                //     controller: _customQuantityController,
                //     keyboardType: TextInputType.number,
                //     style: TextStyle( // <--- THIS CONTROLS THE INPUT FIELD'S TEXT STYLE
                //       fontSize: width*0.035, // Applied the same font size here
                //       fontWeight: FontWeight.w600,
                //       color:  AppColor.primaryColor1,
                //     ),
                //     decoration: InputDecoration(
                //       labelText: 'other',
                //       labelStyle: TextStyle( // <--- THIS IS WHERE YOU APPLY THE STYLE
                //         color:  AppColor.primaryColor5, // Example: Change color based on focus
                //         fontSize: width*0.03, // Use the same font size as tags
                //
                //         fontWeight: FontWeight.w800, // Use the same font weight as tags
                //       ),
                //
                //       contentPadding: EdgeInsets.only(bottom: 12, left: 10),
                //       filled: true,
                //       fillColor:  Colors.white, // Background color based on TextField's 'isSelected' (focus)
                //       border: OutlineInputBorder(
                //         borderRadius: BorderRadius.circular(width*0.1),
                //         borderSide: BorderSide(color: AppColor.primaryColor5, width: 1),
                //       ),
                //       enabledBorder: OutlineInputBorder(
                //         borderRadius: BorderRadius.circular(width*0.1),
                //         borderSide: BorderSide(color: AppColor.primaryColor5, width: 1),
                //       ),
                //       focusedBorder: OutlineInputBorder(
                //         borderRadius: BorderRadius.circular(width*0.1),
                //         // When focused, it's 'selected', so its border color should match the selected tag's color
                //         borderSide: BorderSide(color: AppColor.primaryColor5, width: 1),
                //       ),
                //     ),
                //
                //
                //
                //
                //     onChanged: (value) {
                //       // Optionally handle custom quantity change
                //       if (value.isNotEmpty) {
                //         setState(() {
                //           _selectedQuantity = value;
                //         });
                //         widget.onQuantitySelected(value);
                //
                //       }
                //     },
                //   ),
                // ),
              ],
            ),
          ),
],
          SizedBox(height: height * 0.02),

          // Servings Selection
          Row(
            children: [
              MyManropeText(
                text: 'Servings:',
                color: AppColor.primaryColor2,
                fontWeight: FontWeight.w700,
                fontSize: AppSizer.fontSize14,
              ),
              SizedBox(width: width * 0.025),
              Row(
                children: [
                  // Decrease Button
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        if (_numberOfServings > 1) {
                          _numberOfServings--;
                          widget.onServingsChanged(_numberOfServings);
                        }
                      });
                    },
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey.withOpacity(0.1),
                      ),
                      child: Icon(Icons.remove, size: width * 0.06),
                    ),
                  ),
                  // Quantity Text
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: width * 0.03),
                    alignment: Alignment.center,
                    child: MyManropeText(
                      text: _numberOfServings.toString(),
                    ),
                  ),
                  // Increase Button
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _numberOfServings++;
                        widget.onServingsChanged(_numberOfServings);
                      });
                    },
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey.withOpacity(0.1),
                      ),
                      child: Icon(Icons.add, size: width * 0.06),
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: height * 0.02),

              // Add Meal Button
              Center(
                child: CustomeButton(
                  text: 'Add Meal',
                  onPressed: widget.onTap,
                  horizontalPadding: width * 0.35,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class _AddMealBottomSheetState extends State<AddMealBottomSheet> {
//   late String _selectedMealType;
//   late String _selectedQuantity;
//   late int _numberOfServings;
//
//   @override
//   void initState() {
//     super.initState();
//     _selectedMealType = widget.selectedMealType ?? '';
//     _selectedQuantity = widget.selectedQuantity ?? '';
//     _numberOfServings = widget.selectedServings ?? widget.initialServings;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     double height = MediaQuery.of(context).size.height;
//
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Meal Type Selection
//           MyManropeText(
//             text: 'Meal Type:',
//             color: AppColor.primaryColor2,
//             fontWeight: FontWeight.w700,
//             fontSize: AppSizer.fontSize14,
//           ),
//
//           SizedBox(height: height * 0.02),
//           Wrap(
//             spacing: 8.0,
//             runSpacing: 8.0,
//             children: widget.mealTypes.map((meal) {
//               bool isSelected = _selectedMealType == meal;
//               return GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     _selectedMealType = meal;
//                   });
//                   widget.onMealTypeSelected(meal);
//                 },
//                 child: CommonTagWidget(
//                   text: meal,
//                   isSelected: isSelected,
//                 ),
//               );
//             }).toList(),
//           ),
//
//           SizedBox(height: height * 0.02),
//
//           // Quantity Selection
//           MyManropeText(
//             text: 'Add Qty:',
//             color: AppColor.primaryColor2,
//             fontWeight: FontWeight.w700,
//             fontSize: AppSizer.fontSize14,
//           ),
//
//           SizedBox(height: height * 0.02),
//           Row(
//             children: [
//               Wrap(
//                 spacing: 8.0,
//                 runSpacing: 8.0,
//                 children: widget.quantities.map((quantity) {
//                   bool isSelected = _selectedQuantity == quantity;
//                   return GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         _selectedQuantity = quantity;
//                       });
//                       widget.onQuantitySelected(quantity);
//                     },
//                     child: CommonTagWidget(
//                       text: quantity,
//                       isSelected: isSelected,
//                     ),
//                   );
//                 }).toList(),
//               ),
//               // Custom Quantity Field
//               SizedBox(width: width * 0.05), // Space between quantity options and custom input
//               Container(
//                 width: width * 0.1,
//                 child: TextField(
//                   // controller: _customQuantityController,
//                   keyboardType: TextInputType.number,
//                   decoration: InputDecoration(
//                     labelText: 'Custom',
//                     border: OutlineInputBorder(),
//                     contentPadding: EdgeInsets.symmetric(horizontal: 10),
//                   ),
//                   onChanged: (value) {
//                     // Optionally handle custom quantity change
//                     if (value.isNotEmpty) {
//                       _selectedQuantity = value;
//                     }
//                   },
//                 ),
//               ),
//             ],
//           ),
//
//
//           Row(
//             children: [
//               MyManropeText(
//                 text: 'Servings:',
//                 color: AppColor.primaryColor2,
//                 fontWeight: FontWeight.w700,
//                 fontSize: AppSizer.fontSize14,
//               ),
//               SizedBox(width: width * 0.025),
//               Row(
//                 children: [
//                   // Decrease Button
//                   GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         if (_numberOfServings > 1) {
//                           _numberOfServings--;
//                           widget.onServingsChanged(_numberOfServings);
//                         }
//                       });
//                     },
//                     child: Container(
//                       alignment: Alignment.center,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.grey.withOpacity(0.1),
//                       ),
//                       child: Icon(Icons.remove, size: width * 0.06),
//                     ),
//                   ),
//                   // Quantity Text
//                   Container(
//                     margin: EdgeInsets.symmetric(horizontal: width * 0.03),
//                     alignment: Alignment.center,
//                     child: MyManropeText(
//                       text: _numberOfServings.toString(),
//                     ),
//                   ),
//                   // Increase Button
//                   GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         _numberOfServings++;
//                         widget.onServingsChanged(_numberOfServings);
//                       });
//                     },
//                     child: Container(
//                       alignment: Alignment.center,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.grey.withOpacity(0.1),
//                       ),
//                       child: Icon(Icons.add, size: width * 0.06),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//
//           SizedBox(height: height * 0.02),
//
//           // Add Meal Button
//           Center(
//             child: CustomeButton(
//               text: 'Add Meal',
//               onPressed: widget.onTap,
//               horizontalPadding: width * 0.35,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class AddMealBottomSheet extends StatefulWidget {
//   final List<String> mealTypes;
//   final List<String> quantities;
//   final int initialServings;
//   final Function(String) onMealTypeSelected;
//   final Function(String) onQuantitySelected;
//   final Function(int) onServingsChanged;
//   final Function() onTap; // Added onTap callback
//
//   const AddMealBottomSheet(
//       {Key? key,
//       required this.mealTypes,
//       required this.quantities,
//       required this.initialServings,
//       required this.onMealTypeSelected,
//       required this.onQuantitySelected,
//       required this.onServingsChanged,
//       required this.onTap})
//       : super(key: key);
//
//   @override
//   _AddMealBottomSheetState createState() => _AddMealBottomSheetState();
// }
//
// class _AddMealBottomSheetState extends State<AddMealBottomSheet> {
//   String _selectedMealType = '';
//   String _selectedQuantity = '';
//   int _numberOfServings = 1;
//
//   @override
//   void initState() {
//     super.initState();
//     _numberOfServings = widget.initialServings;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     double height = MediaQuery.of(context).size.height;
//
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Meal Type Selection
//           MyManropeText(
//             text: 'Meal Type:',
//             color: AppColor.primaryColor2,
//             fontWeight: FontWeight.w700,
//             fontSize: AppSizer.fontSize14,
//           ),
//
//           SizedBox(height: height * 0.02),
//           Wrap(
//             spacing: 8.0,
//             runSpacing: 8.0,
//             children: widget.mealTypes.map((meal) {
//               bool isSelected = _selectedMealType == meal;
//               return GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     _selectedMealType = meal;
//                   });
//                   widget.onMealTypeSelected(meal);
//                 },
//                 child: CommonTagWidget(
//                   text: meal,
//                   isSelected: isSelected,
//                 ),
//               );
//             }).toList(),
//           ),
//
//           SizedBox(height: height * 0.02),
//
//           // Quantity Selection
//           MyManropeText(
//             text: 'Add Qty:',
//             color: AppColor.primaryColor2,
//             fontWeight: FontWeight.w700,
//             fontSize: AppSizer.fontSize14,
//           ),
//
//           SizedBox(height: height * 0.02),
//           Wrap(
//             spacing: 8.0,
//             runSpacing: 8.0,
//             children: widget.quantities.map((quantity) {
//               bool isSelected = _selectedQuantity == quantity;
//               return GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     _selectedQuantity = quantity;
//                   });
//                   widget.onQuantitySelected(quantity);
//                 },
//                 child: CommonTagWidget(
//                   text: quantity,
//                   isSelected: isSelected,
//                 ),
//               );
//             }).toList(),
//           ),
//
//           SizedBox(height: height * 0.02),
//
//           // Servings Selection
//           Row(
//             children: [
//               MyManropeText(
//                 text: 'Servings:',
//                 color: AppColor.primaryColor2,
//                 fontWeight: FontWeight.w700,
//                 fontSize: AppSizer.fontSize14,
//               ),
//               SizedBox(width: width * 0.025),
//               Row(
//                 children: [
//                   // Decrease Button
//                   GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         if (_numberOfServings > 1) {
//                           _numberOfServings--;
//                           widget.onServingsChanged(_numberOfServings);
//                         }
//                       });
//                     },
//                     child: Container(
//                       alignment: Alignment.center,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.grey.withOpacity(0.1),
//                       ),
//                       child: Icon(Icons.remove, size: width * 0.06),
//                     ),
//                   ),
//                   // Quantity Text
//                   Container(
//                       margin: EdgeInsets.symmetric(horizontal: width * 0.03),
//                       alignment: Alignment.center,
//                       child: MyManropeText(
//                         text: _numberOfServings.toString(),
//                       )),
//                   // Increase Button
//                   GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         _numberOfServings++;
//                         widget.onServingsChanged(_numberOfServings);
//                       });
//                     },
//                     child: Container(
//                       alignment: Alignment.center,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.grey.withOpacity(0.1),
//                       ),
//                       child: Icon(Icons.add, size: width * 0.06),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//
//           SizedBox(height: height * 0.02),
//
//           // Add Meal Button
//           Center(
//               child: CustomeButton(
//             text: 'Add meal',
//             onPressed: widget.onTap,
//             horizontalPadding: width * 0.35,
//           ))
//           // Center(
//           //   child: ElevatedButton(
//           //     onPressed: () {
//           //       Navigator.pop(context);
//           //     },
//           //     child: Text("Add Meal"),
//           //   ),
//           // ),
//         ],
//       ),
//     );
//   }
// }

class CommonTagWidget extends StatelessWidget {
  final bool? isSelected;
  final String text;

  const CommonTagWidget({
    super.key,
    this.isSelected = false,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColor.primaryColor1, width: 1.0),
        color: isSelected! ? AppColor.primaryColor1 : Colors.white,
        borderRadius: BorderRadius.circular(width * 0.1),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.03,
        vertical: width * 0.012,
      ),
      margin: EdgeInsets.only(
        right: width * 0.02,
        bottom: width * 0.02,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          MyManropeText(
            text: text,
            fontSize: width * 0.035,
            fontWeight: FontWeight.w600,
            color: isSelected! ? Colors.white : AppColor.primaryColor1,
          ),
        ],
      ),
    );
  }
}
