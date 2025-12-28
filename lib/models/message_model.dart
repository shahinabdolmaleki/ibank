class ChatMessage {
  final String text;    // متن پیام
  final bool isMe;      // آیا پیام را کاربر فرستاده؟ (true=کاربر، false=ربات)
  final String time;    // زمان ارسال

  ChatMessage({
    required this.text,
    required this.isMe,
    required this.time,
  });
}