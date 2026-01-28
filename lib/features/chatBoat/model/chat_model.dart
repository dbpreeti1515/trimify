// lib/models/message.dart
import 'dart:io';

class Message {
  final String text;
  final bool isUser; // true for user, false for bot
  final bool isError; // true if the message is an error notification
  final File? imageFile; // Optional file for multimodal input

  Message(this.text, {required this.isUser, this.isError = false, this.imageFile});
}
