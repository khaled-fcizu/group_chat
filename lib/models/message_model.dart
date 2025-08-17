import 'package:chat_app_v2/constants.dart';

class MessageModel {
  final String messageContent;
  final String messageId;
  MessageModel({
    required this.messageContent,
    required this.messageId,
  });
  factory MessageModel.formJson(json) {
    return MessageModel(
      messageContent: json[kMessage],
      messageId: json[kMessageId],
    );
  }
}
