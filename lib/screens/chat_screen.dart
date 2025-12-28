import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class ChatMessage {
  final String text;
  final bool isMe;
  final String time;

  ChatMessage({required this.text, required this.isMe, required this.time});
}

class ChatScreen extends StatefulWidget {
  final String title;
  const ChatScreen({super.key, this.title = 'Chat'});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<ChatMessage> _messages = [];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // نگاشت کلمات کلیدی برای ۳ زبان
  Map<String, Map<String, dynamic>> get _dictionaries => {
    'en': {
      'title': 'Chat Room',
      'hint': 'Type a message...',
      'welcome': 'Hello! How can I help you?',
      'replies': [
        "Interesting! Tell me more...",
        "I'm processing your request.",
        "Can you explain further?",
        "Understood."
      ],
    },
    'de': {
      'title': 'Chatraum',
      'hint': 'Nachricht schreiben...',
      'welcome': 'Hallo! Wie kann ich helfen?',
      'replies': [
        "Interessant! Erzähl mir mehr...",
        "Ich bearbeite Ihre Anfrage.",
        "Können Sie das näher erklären?",
        "Verstanden."
      ],
    },
    'fa': {
      'title': 'چت روم',
      'hint': 'پیام خود را بنویسید...',
      'welcome': 'سلام! چطور می‌تونم کمکت کنم؟',
      'replies': [
        "چه جالب! ادامه بده...",
        "در حال پردازش درخواست شما هستم.",
        "میشه بیشتر توضیح بدی؟",
        "متوجه شدم."
      ],
    },
  };

  @override
  void initState() {
    super.initState();
    // ارسال پیام خوش‌آمدگویی بعد از لود شدن صفحه
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final langCode = Localizations.localeOf(context).languageCode;
      // اگر زبان ناشناخته بود پیش‌فرض انگلیسی باشد
      final dict = _dictionaries[langCode] ?? _dictionaries['en']!;
      _addBotMessage(dict['welcome'] as String);
    });
  }

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      _messages.insert(0, ChatMessage(
        text: _controller.text,
        isMe: true,
        time: _getCurrentTime(),
      ));
    });

    _controller.clear();
    _simulateBotResponse();
  }

  void _simulateBotResponse() {
    Future.delayed(const Duration(seconds: 1), () {
      // دریافت زبان فعلی اپلیکیشن
      final langCode = Localizations.localeOf(context).languageCode;
      final dict = _dictionaries[langCode] ?? _dictionaries['en']!;
      
      final List<String> replies = dict['replies'] as List<String>;
      final randomResponse = replies[Random().nextInt(replies.length)];
      
      _addBotMessage(randomResponse);
    });
  }

  void _addBotMessage(String text) {
    if (!mounted) return;
    setState(() {
      _messages.insert(0, ChatMessage(
        text: text,
        isMe: false,
        time: _getCurrentTime(),
      ));
    });
  }

  String _getCurrentTime() {
    final now = DateTime.now();
    return "${now.hour}:${now.minute.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    
    // دریافت زبان فعلی برای تنظیم متن‌های UI
    final langCode = Localizations.localeOf(context).languageCode;
    final dict = _dictionaries[langCode] ?? _dictionaries['en']!;
    
    // تشخیص جهت متن (فارسی راست‌چین، بقیه چپ‌چین)
    final isRtl = langCode == 'fa';

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(dict['title'] as String),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        centerTitle: true,
        elevation: 2,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              reverse: true,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                return _buildMessageBubble(_messages[index], theme, isRtl);
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: theme.cardColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 5,
                  offset: const Offset(0, -2),
                )
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      // جهت متن بر اساس زبان تنظیم می‌شود
                      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
                      decoration: InputDecoration(
                        hintText: dict['hint'] as String,
                        hintTextDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
                        filled: true,
                        fillColor: isDark ? Colors.grey[800] : Colors.grey[100],
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _sendMessage,
                    child: CircleAvatar(
                      backgroundColor: colorScheme.primary,
                      radius: 22,
                      child: Icon(
                        // در زبان‌های راست‌چین مثل فارسی، گاهی آیکون را آینه می‌کنند
                        // اما آیکون send معمولا ثابت است. اگر خواستید می‌توانید چک کنید:
                        // isRtl ? Icons.send_rounded : Icons.send
                        Icons.send, 
                        color: colorScheme.onPrimary, 
                        size: 20
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage msg, ThemeData theme, bool isRtl) {
    final screenWidth = MediaQuery.of(context).size.width;
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    // رنگ‌ها
    final backgroundColor = msg.isMe 
        ? colorScheme.primary 
        : (isDark ? colorScheme.surfaceContainerHighest : Colors.grey[300]);
    final textColor = msg.isMe 
        ? colorScheme.onPrimary 
        : (isDark ? colorScheme.onSurface : Colors.black87);

    // تعیین سمت پیام:
    // پیام من: همیشه سمت راست (یا End)
    // پیام ربات: همیشه سمت چپ (یا Start)
    // نکته: در حالت RTL، "راست" می‌شود Start و "چپ" می‌شود End.
    // برای اینکه مثل واتس‌اپ باشد (من همیشه راست):
    // اگر فارسی بود: پیام من (راست) = Start
    // اگر انگلیسی/آلمانی بود: پیام من (راست) = End
    // پس ساده‌ترین راه استفاده از Alignment مطلق است:
    
    return Align(
      alignment: msg.isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(maxWidth: screenWidth * 0.75),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomRight: msg.isMe ? Radius.zero : const Radius.circular(18),
            bottomLeft: msg.isMe ? const Radius.circular(18) : Radius.zero,
          ),
        ),
        child: Wrap(
          // تراز محتوای داخل حباب
          alignment: isRtl ? WrapAlignment.start : WrapAlignment.start, 
          crossAxisAlignment: WrapCrossAlignment.end,
          runAlignment: WrapAlignment.end,
          spacing: 8,
          children: [
            Text(
              msg.text,
              // جهت متن داخل حباب
              textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: textColor,
                fontSize: 15,
                height: 1.4,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                msg.time,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: textColor.withOpacity(0.7),
                  fontSize: 10,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}