part of 'chat_cubit.dart';

sealed class ChatState {}

class ChatInitial extends ChatState {}

class ChatSuccess extends ChatState {
  List<MessageModel> messagesList;
  ChatSuccess({required this.messagesList});
}
