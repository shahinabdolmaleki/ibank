import 'package:flutter/material.dart';
import '../utils/app_strings.dart'; // 1. ایمپورت ترجمه
import 'search_details/branch_screen.dart';
import 'search_details/interest_rate_screen.dart';
import 'search_details/exchange_rate_screen.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // دریافت کلمات و تم
    final strings = AppStrings.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;

    return Scaffold(
      // استفاده از رنگ تم
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Text(
                strings['search']!,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textColor),
              ),
              const SizedBox(height: 30),

              Expanded(
                child: ListView(
                  children: [
                    SearchItemCard(
                      title: strings['branch']!,
                      subtitle: strings['branch_sub']!,
                      icon: Icons.account_balance,
                      color: Colors.blueAccent,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BranchScreen())),
                      isDark: isDark,
                      textColor: textColor,
                    ),
                    SearchItemCard(
                      title: strings['interest']!,
                      subtitle: strings['interest_sub']!,
                      icon: Icons.monetization_on,
                      color: Colors.purpleAccent,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const InterestRateScreen())),
                      isDark: isDark,
                      textColor: textColor,
                    ),
                    SearchItemCard(
                      title: strings['exchange_rate']!,
                      subtitle: strings['exchange_rate_sub']!,
                      icon: Icons.currency_exchange,
                      color: Colors.orangeAccent,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ExchangeRateScreen())),
                      isDark: isDark,
                      textColor: textColor,
                    ),
                    SearchItemCard(
                      title: strings['exchange']!,
                      subtitle: strings['exchange_sub']!,
                      icon: Icons.swap_horiz,
                      color: Colors.greenAccent,
                      onTap: () {
                         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Coming Soon...")));
                      },
                      isDark: isDark,
                      textColor: textColor,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SearchItemCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final bool isDark;
  final Color? textColor;

  const SearchItemCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
    required this.isDark,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          // استفاده از رنگ کارت تم
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: isDark ? Colors.black12 : Colors.grey.withOpacity(0.1),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
          border: isDark ? Border.all(color: Colors.white10) : Border.all(color: Colors.grey.shade100),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
                const SizedBox(height: 8),
                Text(subtitle, style: TextStyle(fontSize: 12, color: isDark ? Colors.white54 : Colors.grey.shade500)),
              ],
            ),
            Container(
              width: 60, height: 60,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1), 
                borderRadius: BorderRadius.circular(15)
              ),
              child: Icon(icon, color: color, size: 30),
            ),
          ],
        ),
      ),
    );
  }
}