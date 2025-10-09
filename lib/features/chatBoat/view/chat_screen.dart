import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/chat_controller.dart';
import '../model/chat_model.dart';
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the controller and keep it alive throughout the app
    final controller = Get.put(ChatController());
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
            'Trimify',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)
        ),
        foregroundColor: Colors.white,
        backgroundColor: Colors.teal,
        elevation: 4,
      ),
      body: Column(
        children: <Widget>[
          // Chat Messages List
          Expanded(
            child: Obx(() => ListView.builder(
              controller: controller.scrollController,
              padding: const EdgeInsets.all(8.0),
              reverse: true, // New messages appear at the bottom
              itemBuilder: (_, int index) => _buildMessage(controller.messages[index], screenWidth),
              itemCount: controller.messages.length,
            )),
          ),
          const Divider(height: 1.0),
          // Input Area
          Container(
            decoration: BoxDecoration(color: Theme.of(context).cardColor),
            child: _buildInputComposer(controller),
          ),
        ],
      ),
    );
  }

  // UI for a single chat bubble
  Widget _buildMessage(Message message, double screenWidth) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: <Widget>[
          if (!message.isUser) // Bot Avatar
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: CircleAvatar(
                backgroundColor: message.isError ? Colors.red.shade300 : Colors.teal.shade400,
                child: Icon(
                  message.isError ? Icons.warning_amber : Icons.local_hospital_outlined,
                  color: Colors.white,
                  size: screenWidth * 0.05, // Responsive size
                ),
              ),
            ),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12.0),
              constraints: BoxConstraints(maxWidth: screenWidth * 0.75), // Max width for chat bubble
              decoration: BoxDecoration(
                color: message.isError
                    ? Colors.red.shade50
                    : message.isUser
                    ? Colors.teal.shade100
                    : Colors.grey.shade200,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: message.isUser ? const Radius.circular(16) : const Radius.circular(4),
                  bottomRight: message.isUser ? const Radius.circular(4) : const Radius.circular(16),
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
                  // Display image if sent by user
                  if (message.imageFile != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: Image.file(
                          message.imageFile!,
                          width: screenWidth * 0.6,
                          height: screenWidth * 0.4,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  // Display text
                  Text(
                    message.text,
                    style: TextStyle(
                      fontSize: screenWidth * 0.04, // Responsive text size
                      color: message.isError ? Colors.red.shade800 : Colors.black87,
                      fontStyle: message.isError ? FontStyle.italic : FontStyle.normal,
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

  // UI for the message input field
  Widget _buildInputComposer(ChatController controller) {
    return Obx(() => Container(
      padding: const EdgeInsets.all(8.0),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey, width: 0.5)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Selected Image Preview
          if (controller.selectedImage.value != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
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
                  Expanded(
                    child: Text(
                      'Image selected: Ready to send',
                      style: TextStyle(color: Colors.teal.shade700),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.red),
                    onPressed: controller.removeImage,
                  ),
                ],
              ),
            ),

          // Text Input Row
          Row(
            children: <Widget>[
              // Image Picker Button
              IconButton(
                icon: const Icon(Icons.photo_library, color: Colors.teal),
                onPressed: controller.isLoading.isTrue ? null : controller.pickImage,
              ),
              Flexible(
                child: TextField(
                  controller: controller.textController,
                  onSubmitted: (_) => controller.sendMessage(),
                  decoration: InputDecoration.collapsed(
                    hintText: controller.isLoading.isTrue
                        ? "Waiting for response..."
                        : "Ask about food calories or attach image...",
                  ),
                  enabled: controller.isLoading.isFalse,
                ),
              ),
              // Send Button
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 4.0),
                child: IconButton(
                  icon: controller.isLoading.isTrue
                      ? Container(
                      width: 20,
                      height: 20,
                      child: Center(child: const CircularProgressIndicator(strokeWidth: 2)))
                      : const Icon(Icons.send, color: Colors.teal),
                  onPressed: controller.isLoading.isTrue
                      ? null
                      : () => controller.sendMessage(),
                ),
              ),
            ],
          ),
        ],
      ),
    ));
  }
}
