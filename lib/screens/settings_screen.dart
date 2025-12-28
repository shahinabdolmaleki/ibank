import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../constants.dart';
import '../utils/app_strings.dart'; // 1. ایمپورت ترجمه
import '../bloc/settings/settings_bloc.dart';
import '../bloc/settings/settings_state.dart';
import '../bloc/settings/settings_event.dart';
import 'language_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // دریافت کلمات ترجمه شده
    final strings = AppStrings.of(context);
    // تشخیص دارک مود برای تنظیم آیکون‌ها
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;

    return Scaffold(
      // رنگ پس‌زمینه را از تم می‌گیرد (که در main.dart تنظیم کردیم)
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(strings['settings']!, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        // رنگ اپ‌بار و آیکون‌ها از تم گرفته می‌شود
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        elevation: 0,
        automaticallyImplyLeading: false, // چون در تب است، دکمه بک ندارد
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // --- گزینه تغییر تم ---
            _buildSettingsItem(
              context,
              icon: Icons.brightness_6,
              title: strings['appearance']!,
              subtitle: "Light, Dark, Auto", // می‌توانید این را هم ترجمه کنید
              onTap: () => _showThemeDialog(context, strings),
              isDark: isDark,
              textColor: textColor,
            ),
            
            const SizedBox(height: 15),

            // --- گزینه تغییر زبان ---
            _buildSettingsItem(
              context,
              icon: Icons.language,
              title: strings['language']!,
              subtitle: "English, German, Persian",
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const LanguageScreen()));
              },
              isDark: isDark,
              textColor: textColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsItem(BuildContext context, {
    required IconData icon, 
    required String title, 
    required String subtitle, 
    required VoidCallback onTap,
    required bool isDark,
    required Color? textColor,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
        decoration: BoxDecoration(
          // رنگ کارت داینامیک
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: isDark ? Colors.black12 : Colors.grey.withOpacity(0.1), 
              blurRadius: 10, 
              offset: const Offset(0, 5)
            )
          ],
          border: isDark ? Border.all(color: Colors.white10) : Border.all(color: Colors.grey.shade100),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: kPrimaryColor.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: kPrimaryColor),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textColor)),
                  Text(subtitle, style: TextStyle(color: isDark ? Colors.white54 : Colors.grey.shade500, fontSize: 12)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: isDark ? Colors.white54 : Colors.grey),
          ],
        ),
      ),
    );
  }

  void _showThemeDialog(BuildContext context, Map<String, String> strings) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor, // رنگ دیالوگ
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) {
        return BlocBuilder<SettingsBloc, SettingsState>(
          builder: (context, state) {
            final textColor = Theme.of(context).textTheme.bodyMedium?.color;
            return Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(strings['appearance']!, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: textColor)),
                  const SizedBox(height: 20),
                  _buildThemeOption(context, strings['system_default']!, ThemeMode.system, state.themeMode, textColor),
                  _buildThemeOption(context, strings['light_mode']!, ThemeMode.light, state.themeMode, textColor),
                  _buildThemeOption(context, strings['dark_mode']!, ThemeMode.dark, state.themeMode, textColor),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildThemeOption(BuildContext context, String title, ThemeMode mode, ThemeMode currentMode, Color? textColor) {
    bool isSelected = mode == currentMode;
    return ListTile(
      title: Text(title, style: TextStyle(
        color: isSelected ? kPrimaryColor : textColor, 
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)
      ),
      trailing: isSelected ? const Icon(Icons.check_circle, color: kPrimaryColor) : Icon(Icons.circle_outlined, color: textColor),
      onTap: () {
        context.read<SettingsBloc>().add(ChangeTheme(mode));
        Navigator.pop(context);
      },
    );
  }
}