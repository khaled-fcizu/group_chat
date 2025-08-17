import 'package:chat_app_v2/constants.dart';
import 'package:chat_app_v2/cubits/chat%20cubit/chat_cubit.dart';
import 'package:chat_app_v2/models/message_model.dart';
import 'package:chat_app_v2/widgets/Custom_chat_bubble.dart';
import 'package:chat_app_v2/widgets/custom_chat_bubble_for_friend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatView extends StatelessWidget {
  static final String id = 'chat';
  TextEditingController controller = TextEditingController();
  ScrollController scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    final String? messageId =
        FirebaseAuth.instance.currentUser!.email;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: kPrimaryColor,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                'assets/images/message_8604203.png',
                width: 30,
                height: 30,
                color: Colors.white,
              ),
            ),
            Text(
              'Chat',
              style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontFamily: 'Pacifico',
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<ChatCubit, ChatState>(
              builder: (context, state) {
                var messagesList =
                    BlocProvider.of<ChatCubit>(context).messagesList;
                return ListView.builder(
                  reverse: true,
                  controller: scrollController,
                  itemCount: messagesList.length,
                  itemBuilder: (context, index) {
                    return messagesList[index].messageId == messageId
                        ? CustomChatBubble(
                          messageModel: messagesList[index],
                        )
                        : CustomChatBubbleForFriend(
                          messageModel: messagesList[index],
                        );
                  },
                );
              },
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: TextField(
                controller: controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: kPrimaryColor),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      BlocProvider.of<ChatCubit>(context).addMessage(
                        message: controller.text,
                        email: messageId!,
                      );
                      String value = controller.value.text.trim();
                      if (value.isNotEmpty) {
                        controller.clear();
                        scrollController.animateTo(
                          0,
                          duration: Duration(microseconds: 500),
                          curve: Curves.ease,
                        );
                      }
                    },
                    icon: Icon(Icons.send, color: kPrimaryColor),
                  ),
                  hintText: 'Send Message',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
