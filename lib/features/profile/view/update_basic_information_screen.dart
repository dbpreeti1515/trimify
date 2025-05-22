import 'package:desa/features/profile/controllers/update_profile_controller.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/components/buttons/customeElevatedButton.dart'
    show CustomeButton;
import '../../../utils/components/textfields/customeTextField.dart'
    show MyTextFeild;
import '../../../utils/resuableScreenStructure/resuable_screen_structure.dart'
    show ReusableScreenStructure;

class UpdateBasicInformationScreen extends StatefulWidget {
  UpdateBasicInformationScreen({
    super.key,
    required String firstName,
    required String lastName,
    required String phone,
    required String gender,
  })  : _firstName = firstName,
        _lastName = lastName,
        _phone = phone,
        _gender = gender;

  final String _firstName;
  final String _lastName;
  final String _phone;
  final String _gender;

  @override
  State<UpdateBasicInformationScreen> createState() => _UpdateBasicInformationScreenState();
}

class _UpdateBasicInformationScreenState extends State<UpdateBasicInformationScreen> {
  final _formKey = GlobalKey<FormState>();

  final UpdateProfileController _controller =
      Get.put(UpdateProfileController());


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _initializeControllerFields();

  }
  @override
  Widget build(BuildContext context) {
    // Initialize controller fields once when widget builds

    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        ReusableScreenStructure(
          title: 'Personal Information',
          description: 'Edit your personal and physical details.',
          bodyContent: Column(
            children: [
              SizedBox(height: size.height * 0.03),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    MyTextFeild(
                      controller: _controller.firstNameController,
                      hintText: 'First Name',
                      validator: 'Name',
                    ),
                    SizedBox(height: size.height * 0.02),
                    MyTextFeild(
                      controller: _controller.lastNameController,
                      hintText: 'Last Name',
                      validator: 'LastName',
                    ),
                    SizedBox(height: size.height * 0.02),
                    MyTextFeild(
                      controller: _controller.phoneController,
                      hintText: 'Phone number',
                      validator: 'Phone',
                      keyboardType: TextInputType.phone,
                    ),
                    SizedBox(height: size.height * 0.02),
                    _genderDropdown(context),
                  ],
                ),
              ),
              SizedBox(height: size.height * 0.015),
              CustomeButton(
                horizontalPadding: size.width * 0.285,
                text: 'Update Information',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _controller.updateUserBasicInfo(context);
                  }
                },
              ),
            ],
          ),
        ),
        Obx(() {
          if (_controller.isUpdateLoading.value) {
            return Positioned.fill(
              child: Container(
                color: Colors.black.withAlpha(100),
                child: const Center(
                  child: CircularProgressIndicator(
                    color: AppColor.primaryColor1,
                  ),
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        }),
      ],
    );
  }

  void _initializeControllerFields() {
    _controller.firstNameController.text = widget._firstName;
    _controller.lastNameController.text = widget._lastName;
    _controller.phoneController.text = widget._phone;

    final normalizedGender = _capitalize(widget._gender);
    final validGenders = {'Male', 'Female', 'Other'};
    _controller.selectedGender.value =
        validGenders.contains(normalizedGender) ? normalizedGender : 'Male';
  }

  String _capitalize(String input) {
    if (input.isEmpty) return input;
    return input[0].toUpperCase() + input.substring(1).toLowerCase();
  }

  Widget _genderDropdown(BuildContext context) {
    final size = MediaQuery.of(context).size;
    const genders = ['Male', 'Female', 'Other'];

    return Obx(() {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
        width: size.width * 0.9,
        height: size.height * 0.064,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
            color: AppColor.primaryColor1,
            width: 1.4,
          ),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: _controller.selectedGender.value,
            hint: MyManropeText(
              text: 'Select Gender',
              color: AppColor.primaryColor1,
              fontSize: size.width * 0.03,
            ),
            isExpanded: true,
            icon: const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: AppColor.primaryColor1,
            ),
            iconSize: size.width * 0.065,
            items: genders.map((gender) {
              return DropdownMenuItem<String>(
                value: gender,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: MyManropeText(
                    text: gender,
                    color: AppColor.primaryColor1,
                    fontSize: size.width * 0.035,
                  ),
                ),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                _controller.selectedGender.value = value;
              }
            },
          ),
        ),
      );
    });
  }
}

// class UpdateBasicInformationScreen extends StatelessWidget {
//   UpdateBasicInformationScreen({
//     super.key,
//     required this.firstName,
//     required this.lastName,
//     required this.phone,
//     required this.gender,
//   });
//
//   String firstName;
//   String lastName;
//
//   String phone;
//
//   String gender;
//
//   final formKey = GlobalKey<FormState>();
//   final controller = Get.put(UpdateProfileController());
//
//   @override
//   Widget build(BuildContext context) {
//     controller.firstNameController.text = firstName;
//     controller.lastNameController.text = lastName;
//     controller.phoneController.text = phone;
//     gender = gender.isNotEmpty
//         ? gender[0].toUpperCase() + gender.substring(1)
//         : gender;
//     if (gender == 'Male' || gender == 'Female' || gender == 'Other') {
//       controller.selectedGender.value = gender;
//     } else {
//       controller.selectedGender.value = "Male";
//     }
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     return Stack(
//       children: [
//         ReusableScreenStructure(
//             title: 'Personal Information',
//             description: 'Edit your personal and physical details.',
//             bodyContent: Column(
//               children: [
//                 // Header Text
//                 SizedBox(height: height * 0.03),
//
//                 // Form Fields
//                 Form(
//                   key: formKey,
//                   child: Column(
//                     children: [
//                       MyTextFeild(
//                         controller: controller.firstNameController,
//                         hintText: 'First Name',
//                         validator: 'First Name',
//                       ),
//                       SizedBox(height: height * 0.02),
//                       MyTextFeild(
//                         controller: controller.lastNameController,
//                         hintText: 'Last Name',
//                         validator: 'Last Name',
//                       ),
//                       SizedBox(height: height * 0.02),
//                       MyTextFeild(
//                         controller: controller.phoneController,
//                         hintText: 'Phone number',
//                         validator: 'Phone',
//                         keyboardType: TextInputType.phone,
//                       ),
//                       SizedBox(height: height * 0.02),
//                       genderDropdown(context)
//                     ],
//                   ),
//                 ),
//
//                 SizedBox(height: height * 0.015),
//
//                 // Button
//                 CustomeButton(
//                   horizontalPadding: width * 0.285,
//                   text: 'Update Information',
//                   onPressed: () {
//                     if (formKey.currentState!.validate()) {
//                       controller.updateUserBasicInfo(context);
//                     }
//                   },
//                 ),
//               ],
//             )),
//         Obx(() {
//           if (controller.isUpdateLoading.value) {
//             return Positioned.fill(
//                 child: Container(
//               color: Colors.black.withAlpha(100),
//               child: const Center(
//                   child: CircularProgressIndicator(
//                 color: AppColor.primaryColor1,
//               )),
//             ));
//           } else {
//             return Container();
//           }
//         }),
//       ],
//     );
//   }
//
//   Widget genderDropdown(BuildContext context) {
//     var size = MediaQuery.of(context).size;
//     var width = size.width;
//     var height = size.height;
//     return StatefulBuilder(
//       builder: (context, setState) {
//         final List<String> genders = ['Male', 'Female', 'Other'];
//
//         return Obx(() {
//           return Container(
//             padding: EdgeInsets.symmetric(horizontal: width * 0.03),
//             width: width * 0.9,
//             height: height * 0.064,
//             decoration: BoxDecoration(
//               color: Colors.transparent,
//               borderRadius: BorderRadius.circular(5),
//               border: Border.all(
//                 color: AppColor.primaryColor1,
//                 width: 1.4,
//               ),
//             ),
//             child: DropdownButtonHideUnderline(
//               child: DropdownButton<String>(
//                 value: controller.selectedGender.value,
//                 hint: MyManropeText(
//                   text: controller.selectedGender.value ?? 'Select Gender',
//                   color: AppColor.primaryColor1,
//                   fontSize: width * 0.03,
//                 ),
//                 isExpanded: true,
//                 icon: const Icon(Icons.keyboard_arrow_down_rounded,
//                     color: AppColor.primaryColor1),
//                 iconSize: width * 0.065,
//                 items: genders.map((gender) {
//                   return DropdownMenuItem<String>(
//                     value: gender,
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 8.0),
//                       child: MyManropeText(
//                         text: gender,
//                         color: AppColor.primaryColor1,
//                         fontSize: width * 0.035,
//                       ),
//                     ),
//                   );
//                 }).toList(),
//                 onChanged: (value) {
//                   if (value != null) {
//                     controller.selectedGender.value = value;
//                   }
//                 },
//               ),
//             ),
//           );
//         });
//       },
//     );
//   }
// }
