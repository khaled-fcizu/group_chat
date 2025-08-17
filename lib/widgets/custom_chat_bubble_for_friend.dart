import 'package:chat_app_v2/constants.dart';
import 'package:chat_app_v2/models/message_model.dart';
import 'package:flutter/material.dart';

class CustomChatBubbleForFriend extends StatelessWidget {
  CustomChatBubbleForFriend({super.key, required this.messageModel});
  final MessageModel messageModel;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
            bottomLeft: Radius.circular(15),
          ),
          color: const Color.fromARGB(255, 46, 115, 171),
        ),
        margin: EdgeInsets.all(7),
        padding: EdgeInsets.only(
          left: 15,
          right: 15,
          top: 20,
          bottom: 20,
        ),
        child: Text(
          messageModel.messageContent,
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
      ),
    );
  }
}
