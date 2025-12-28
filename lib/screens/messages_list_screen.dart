import 'package:flutter/material.dart';
import '../utils/app_strings.dart';
import 'chat_screen.dart'; // صفحه چت که در ادامه می‌سازیم

class MessagesListScreen extends StatelessWidget {
  const MessagesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;
    final cardColor = Theme.of(context).cardColor;

    // داده‌های نمونه لیست پیام‌ها
    final List<Map<String, dynamic>> messages = [
      {'icon': Icons.account_balance, 'color': Colors.indigo, 'title': strings['bank_of_america'], 'subtitle': 'Mechanl in NJ for \$1,200?', 'time': 'Today'},
      {'icon': Icons.person, 'color': Colors.redAccent, 'title': 'Account', 'subtitle': 'Your account is limited...', 'time': '12/10'},
      {'icon': Icons.notifications, 'color': Colors.blue, 'title': 'Alert', 'subtitle': 'Your statement is ready...', 'time': '11/10'},
      {'icon': Icons.payment, 'color': Colors.orange, 'title': strings['paypal'], 'subtitle': 'Your account has been locked...', 'time': '10/11'},
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(strings['message']!, style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
        centerTitle: false,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        automaticallyImplyLeading: false, // چون در تب است
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: messages.length,
        itemBuilder: (context, index) {
          final item = messages[index];
          return GestureDetector(
            onTap: () {
              // باز کردن صفحه چت با عنوان انتخاب شده
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (_) => ChatScreen(title: item['title']))
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 15),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: isDark ? Colors.black12 : Colors.grey.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5)
                  )
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: item['color'],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(item['icon'], color: Colors.white, size: 24),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(item['title'], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textColor)),
                            Text(item['time'], style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item['subtitle'],
                          style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}