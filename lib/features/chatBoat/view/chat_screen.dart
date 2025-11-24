import 'package:desa/features/chatBoat/view/food_scanner_screen.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../utils/constants/app_colors.dart';
import '../controller/chat_controller.dart';
import '../model/chat_model.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ChatController());
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColor.cardBackGroundBlueColor,
      appBar: AppBar(
        backgroundColor: AppColor.cardBackGroundBlueColor,
        surfaceTintColor: AppColor.appBackgroundColor,
        title: MyManropeText(
          text: "Trimify Chat",
          fontSize: width * 0.06,
        ),
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: Obx(() => ListView.builder(
                  controller: controller.scrollController,
                  padding: EdgeInsets.all(width * 0.025),
                  reverse: true,
                  itemBuilder: (_, int index) =>
                      _buildMessage(controller.messages[index], width, height),
                  itemCount: controller.messages.length,
                )),
          ),
          const Divider(height: 1.0),
          // Input Area
          Container(
            decoration: const BoxDecoration(color: AppColor.transparent),
            child: _buildInputComposer(controller, width, height, context),
          ),
          SizedBox(
            height: height * 0.02,
          )
        ],
      ),
    );
  }

  // UI for a single chat bubble
  Widget _buildMessage(Message message, double width, double height) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: height * 0.008),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment:
            message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: <Widget>[
          if (!message.isUser) // Bot Avatar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.02),
              child: CircleAvatar(
                  backgroundColor: message.isError
                      ? Colors.red.shade300
                      : AppColor.primaryColor2,
                  child: Padding(
                    padding: EdgeInsets.all(width * 0.018),
                    child:
                        SvgPicture.asset("assets/homePageIcons/staricon.svg"),
                  )),
            ),
          Flexible(
            child: Container(
              padding: EdgeInsets.all(
                  message.imageFile != null ? width * 0.01 : width * 0.01),
              constraints: BoxConstraints(maxWidth: width * 0.75),
              // Max width for chat bubble
              decoration: BoxDecoration(
                color: message.isError
                    ? Colors.red.shade50
                    : message.isUser
                        ? AppColor.primaryColor2
                        : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: message.isUser
                      ? const Radius.circular(16)
                      : const Radius.circular(4),
                  bottomRight: message.isUser
                      ? const Radius.circular(4)
                      : const Radius.circular(16),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    spreadRadius: 1,
                    blurRadius: 3,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (message.imageFile != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(13),
                      child: Image.file(
                        message.imageFile!,
                        width: width * 0.6,
                        height: width * 0.4,
                        fit: BoxFit.cover,
                      ),
                    ),
                  if (message.text.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: height * 0.0035, horizontal: width * 0.006),
                      child: MyManropeText(
                        text: message.text,
                        fontWeight: FontWeight.w500,
                        maxLines: 10000,
                        color: message.isError
                            ? Colors.red.shade800
                            : message.isUser
                                ? AppColor.white
                                : Colors.black,
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (message.isUser) const SizedBox(width: 8.0),
        ],
      ),
    );
  }

  Widget _buildInputComposer(ChatController controller, double width,
      double height, BuildContext context) {
    return Obx(() => Container(
          padding: EdgeInsets.symmetric(vertical: height * 0.013),
          decoration: BoxDecoration(
            border: Border(
                top: BorderSide(color: Colors.grey, width: width * 0.001)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Selected Image Preview
              if (controller.selectedImage.value != null)
                Padding(
                  padding:  EdgeInsets.only(bottom: height*0.01),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: Image.file(
                          controller.selectedImage.value!,
                          height: 50,
                          width: 50,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: MyManropeText(
                          text: "Image selected: Ready to send",
                          color: AppColor.primaryColor2,
                          fontWeight: FontWeight.w500,
                        ),

                        // Text(
                        //   'Image selected: Ready to send',
                        //   style: TextStyle(color: Colors.teal.shade700),
                        // ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: controller.removeImage,
                      ),
                    ],
                  ),
                ),

              // Text Input Row
              SizedBox(
                width: AppSizer.width * 0.9,
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.02),
                        decoration: BoxDecoration(
                            color: AppColor.white,
                            borderRadius: BorderRadius.circular(width * 0.03)),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: controller.textController,
                                onSubmitted: (_) => controller.sendMessage(),
                                decoration: InputDecoration.collapsed(
                                  hintText: controller.isLoading.isTrue
                                      ? "Waiting for response..."
                                      : "Type your message...",
                                ),
                                enabled: controller.isLoading.isFalse,
                              ),
                            ),
                            IconButton(
                              icon: SvgPicture.asset(
                                  "assets/homePageIcons/clipIcon.svg"),
                              onPressed: controller.isLoading.isTrue
                                  ? null
                                  : () => controller.pickImage(context),
                            ),
                            // IconButton(
                            //   icon: SvgPicture.asset(
                            //     color: Colors.black,
                            //       "assets/homePageIcons/ai_image_scan.svg"),
                            //   onPressed: () {
                            //     Navigator.of(context).push(MaterialPageRoute(builder: (context) => FoodScannerScreen()));
                            //   },
                            // ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      width: width * 0.02,
                    ),
                    Container(
                      decoration: const BoxDecoration(
                          color: AppColor.primaryColor1,
                          shape: BoxShape.circle),
                      // margin: const EdgeInsets.symmetric(horizontal: 2.0),
                      child: IconButton(
                        icon: SizedBox(
                          child: controller.isLoading.isTrue
                              ? const Center(
                                  child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColor.white,
                                ))
                              : Center(
                                  child: SvgPicture.asset(
                                    "assets/homePageIcons/send.svg",
                                    width: width * 0.045,
                                    height: height * 0.025,
                                  ),
                                ),
                        ),
                        onPressed: controller.isLoading.isTrue
                            ? null
                            : () => controller.sendMessage(),
                      ),
                    ),
                    SizedBox(
                      width: width * 0.02,
                    ),
                    Container(
                      decoration: const BoxDecoration(
                          color: AppColor.primaryColor1,
                          shape: BoxShape.circle),
                      // margin: const EdgeInsets.symmetric(horizontal: 2.0),
                      child: IconButton(
                        icon: SizedBox(
                          child: controller.isLoading.isTrue
                              ? const Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColor.white,
                              ))
                              : Center(
                            child: SvgPicture.asset(
                              "assets/homePageIcons/ai_image_scan.svg",
                              width: width * 0.045,
                              height: height * 0.025,
                            ),
                          ),
                        ),
                        onPressed: controller.isLoading.isTrue
                            ? null
                            : () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => FoodScannerScreen())),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ));
  }
}
