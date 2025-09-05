class MessageModel {
  final String message;
  final String sender;
  final String time;
  final String? imagePath;

  MessageModel({
    required this.message,
    required this.sender,
    required this.time,
    this.imagePath,
  });
}

List<MessageModel> messages = [];