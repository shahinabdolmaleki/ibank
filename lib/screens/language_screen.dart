import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:country_flags/country_flags.dart';
import '../constants.dart';
import '../utils/app_strings.dart'; // 1. ایمپورت ترجمه
import '../bloc/settings/settings_bloc.dart';
import '../bloc/settings/settings_state.dart';
import '../bloc/settings/settings_event.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. دریافت استرینگ‌ها و اطلاعات تم
    final strings = AppStrings.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;
    final cardColor = Theme.of(context).cardColor;

    return Scaffold(
      // استفاده از رنگ پس‌زمینه تم
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        // عنوان ترجمه شده
        title: Text(strings['language']!, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        // رنگ‌های هدر از تم
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        elevation: 0,
        leading: IconButton(
          // رنگ آیکون بازگشت داینامیک
          icon: Icon(Icons.arrow_back_ios, color: isDark ? Colors.white : Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _buildLanguageItem(context, "English", "US", const Locale('en'), state.locale, isDark, cardColor, textColor),
              _buildLanguageItem(context, "German (Deutsch)", "DE", const Locale('de'), state.locale, isDark, cardColor, textColor),
              _buildLanguageItem(context, "Persian (Farsi)", "IR", const Locale('fa'), state.locale, isDark, cardColor, textColor),
            ],
          );
        },
      ),
    );
  }

  Widget _buildLanguageItem(
    BuildContext context, 
    String name, 
    String countryCode, 
    Locale locale, 
    Locale currentLocale,
    bool isDark,
    Color cardColor,
    Color? textColor,
  ) {
    bool isSelected = locale.languageCode == currentLocale.languageCode;

    return GestureDetector(
      onTap: () {
        context.read<SettingsBloc>().add(ChangeLanguage(locale));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        decoration: BoxDecoration(
          // استفاده از رنگ کارت تم
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
          // بردر در حالت دارک ملایم‌تر
          border: Border.all(
            color: isSelected 
                ? kPrimaryColor 
                : (isDark ? Colors.white10 : Colors.grey.shade200)
          ),
          // سایه در حالت دارک کمتر
          boxShadow: [
            BoxShadow(
              color: isDark ? Colors.black12 : Colors.grey.withOpacity(0.05), 
              blurRadius: 10
            )
          ],
        ),
        child: Row(
          children: [
            // پرچم کشور
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: SizedBox(
                width: 30,
                height: 20,
                child: CountryFlag.fromCountryCode(countryCode),
              ),
            ),
            const SizedBox(width: 15),
            
            // نام زبان
            Expanded(
              child: Text(
                name,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  // رنگ متن بر اساس تم و انتخاب
                  color: isSelected ? kPrimaryColor : textColor,
                ),
              ),
            ),
            
            // تیک انتخاب
            if (isSelected)
              const Icon(Icons.check, color: kPrimaryColor),
          ],
        ),
      ),
    );
  }
}