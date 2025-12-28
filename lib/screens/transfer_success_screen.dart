import 'package:flutter/material.dart';
import '../constants.dart';
import '../utils/app_strings.dart'; // فایل ترجمه
import 'main_screen.dart'; // برای بازگشت به خانه

class TransferSuccessScreen extends StatelessWidget {
  final String amount;
  final String name;

  const TransferSuccessScreen({
    super.key, 
    required this.amount, 
    required this.name
  });

  @override
  Widget build(BuildContext context) {
    // 1. دریافت متغیرهای زبان و تم
    final strings = AppStrings.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scaffoldColor = Theme.of(context).scaffoldBackgroundColor;
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;

    return Scaffold(
      backgroundColor: scaffoldColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              
              // 2. تصویر موفقیت
              // اگر عکس success.png ندارید، موقتا این خط را کامنت کنید و از Icon استفاده کنید
              Image.asset(
                'assets/image/success.png', 
                height: 200,
                errorBuilder: (context, error, stackTrace) {
                  // اگر عکس پیدا نشد، یک آیکون نمایش بده
                  return const Icon(Icons.check_circle, size: 150, color: kPrimaryColor);
                },
              ),
              
              const SizedBox(height: 40),
              
              // 3. تیتر موفقیت
              Text(
                strings['transfer_successful']!,
                style: const TextStyle(
                  color: kPrimaryColor,
                  fontSize: 22,
                  fontWeight: FontWeight.bold
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 15),
              
              // 4. پیام جزئیات (RichText برای چند رنگ کردن متن)
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                    color: isDark ? Colors.white70 : Colors.grey, // رنگ متن توضیحات
                    fontSize: 14, 
                    fontFamily: 'Roboto' // یا فونت پیش‌فرض شما
                  ),
                  children: [
                    TextSpan(text: "${strings['transfer_success_msg']!} \n"),
                    
                    // نمایش مبلغ با رنگ قرمز/متمایز
                    TextSpan(
                      text: "$amount ", 
                      style: const TextStyle(
                        color: Colors.redAccent, 
                        fontWeight: FontWeight.bold,
                        fontSize: 16
                      )
                    ),
                    
                    const TextSpan(text: " to "), // کلمه ربط (میتوانید به ترجمه اضافه کنید)
                    
                    // نمایش نام گیرنده با رنگ اصلی
                    TextSpan(
                      text: "$name!", 
                      style: const TextStyle(
                        color: kPrimaryColor, 
                        fontWeight: FontWeight.bold,
                        fontSize: 16
                      )
                    ),
                  ],
                ),
              ),
              
              const Spacer(),
              
              // 5. دکمه بازگشت به خانه (Confirm)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    // پاک کردن تاریخچه و رفتن به صفحه اصلی
                    Navigator.pushAndRemoveUntil(
                      context, 
                      MaterialPageRoute(builder: (_) => const MainScreen()), 
                      (route) => false
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 5,
                    shadowColor: kPrimaryColor.withOpacity(0.4),
                  ),
                  child: Text(
                    strings['back_to_home'] ?? 'Done', // متن دکمه
                    style: const TextStyle(
                      color: Colors.white, 
                      fontSize: 16, 
                      fontWeight: FontWeight.bold
                    )
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}