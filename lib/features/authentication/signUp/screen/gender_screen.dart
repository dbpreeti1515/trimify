import 'package:desa/features/authentication/signUp/controller/genter_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class GenderScreen extends StatelessWidget {
  final GenderController controller = Get.put(GenderController());

  GenderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: media.size.width * 0.05,
            vertical: media.size.height * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.arrow_back),
              SizedBox(height: media.size.height * 0.02),
              Text(
                "Welcome to Trimify.",
                style: TextStyle(
                  fontSize: media.size.width * 0.06,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                ),
              ),
              SizedBox(height: media.size.height * 0.01),
              Text(
                "What’s your gender?",
                style: TextStyle(
                  fontSize: media.size.width * 0.05,
                ),
              ),
              SizedBox(height: media.size.height * 0.03),
              // Female
              Obx(() => GenderCard(
                    label: "Female",
                    imagePath: "assets/signUp_assets/female_svg_G.svg",
                    isSelected: controller.selectedGender.value == "Female",
                    onTap: () => controller.selectGender("Female"),
                  )),
              SizedBox(height: media.size.height * 0.02),
              // Male
              Obx(() => GenderCard(
                    label: "Male",
                    imagePath: "assets/signUp_assets/female_svg_G.svg",
                    // Replace with your actual male image
                    isSelected: controller.selectedGender.value == "Male",
                    onTap: () => controller.selectGender("Male"),
                  )),
              SizedBox(height: media.size.height * 0.02),
              // Other
              Obx(() => GenderCard(
                    label: "Other",
                    imagePath: null,
                    isSelected: controller.selectedGender.value == "Other",
                    onTap: () => controller.selectGender("Other"),
                  )),
              Spacer(),
              Center(
                child: Column(
                  children: [
                    Text("Already have an account?"),
                    SizedBox(height: media.size.height * 0.01),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: media.size.width * 0.2,
                          vertical: media.size.height * 0.015,
                        ),
                      ),
                      onPressed: () {},
                      child: Text("Login"),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class GenderCard extends StatelessWidget {
  final String label;
  final String? imagePath;
  final bool isSelected;
  final VoidCallback onTap;

  const GenderCard({
    super.key,
    required this.label,
    this.imagePath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(media.size.width * 0.03),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue[100] : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey.shade300,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 6,
              offset: Offset(0, 3),
            )
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: media.size.width * 0.045,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (imagePath != null)
              SvgPicture.asset(
                imagePath!,
                // width: media.size.width * 0.25,
              ),
          ],
        ),
      ),
    );
  }
}
