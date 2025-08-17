import 'package:bloc/bloc.dart';
import 'package:chat_app_v2/constants.dart';
import 'package:chat_app_v2/models/message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meta/meta.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());
  final messages = FirebaseFirestore.instance.collection(kMessages);
  List<MessageModel> messagesList = [];
  void addMessage({required String message, required String email}) {
    messages.add({
      kMessage: message,
      kCurrentTime: DateTime.now(),
      'messageId': email,
    });
  }

  void getMessages() {
    messages
        .orderBy(kCurrentTime, descending: true)
        .snapshots()
        .listen((event) {
          messagesList = [];
          for (var doc in event.docs) {
            messagesList.add(MessageModel.formJson(doc));
          }
          emit(ChatSuccess(messagesList: messagesList));
        });
  }
}
