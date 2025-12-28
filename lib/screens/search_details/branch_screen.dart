import 'package:flutter/material.dart';
import '../../constants.dart';
import '../../utils/app_strings.dart';

class BranchScreen extends StatelessWidget {
  const BranchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // متغیرهای تم و ترجمه
    final strings = AppStrings.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = Theme.of(context).cardColor;
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;
    final scaffoldColor = Theme.of(context).scaffoldBackgroundColor;

    return Scaffold(
      body: Stack(
        children: [
          // 1. نقشه فیک (پس‌زمینه)
          Container(
            width: double.infinity,
            height: double.infinity,
            color: isDark ? const Color(0xFF2C2C2C) : Colors.grey.shade200,
            child: Stack(
              children: [
                // آیکون بزرگ نقشه در وسط (جایگزین نقشه واقعی)
                Center(
                  child: Icon(
                    Icons.map_outlined, 
                    size: 100, 
                    color: isDark ? Colors.white10 : Colors.black12
                  ),
                ),
                // شبیه‌سازی چند پین (Marker) روی نقشه برای زیبایی
                Positioned(top: 150, left: 100, child: _buildFakePin()),
                Positioned(top: 250, right: 80, child: _buildFakePin()),
                Positioned(top: 300, left: 50, child: _buildFakePin()),
                Positioned(top: 400, right: 150, child: _buildFakePin()),
              ],
            ),
          ),
          
          // دکمه بازگشت و تایتل
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)]
                      ),
                      child: Icon(Icons.arrow_back_ios, size: 20, color: textColor),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: cardColor.withOpacity(0.9), 
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: Text(strings['branch']!, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textColor)),
                  ),
                ],
              ),
            ),
          ),

          // 2. لیست پایین صفحه (Bottom Sheet)
          DraggableScrollableSheet(
            initialChildSize: 0.45,
            minChildSize: 0.3,
            maxChildSize: 0.8,
            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
                  boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 20, offset: Offset(0, -5))]
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ListView(
                  controller: scrollController,
                  children: [
                    const SizedBox(height: 10),
                    Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(10)))),
                    const SizedBox(height: 20),
                    
                    // اینپوت سرچ
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white10 : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(15)
                      ),
                      child: TextField(
                        style: TextStyle(color: textColor),
                        decoration: InputDecoration(
                          icon: const Icon(Icons.search, color: Colors.grey),
                          hintText: strings['search_hint'],
                          hintStyle: TextStyle(color: Colors.grey.shade500),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // لیست آیتم‌ها
                    _buildBranchItem("Bank 1656 Union Street", "50 m", textColor),
                    _buildBranchItem("Bank Secaucus", "1.2 km", textColor),
                    _buildBranchItem("Bank 1657 Riverside Drive", "5.3 km", textColor),
                    _buildBranchItem("Bank Rutherford", "70 m", textColor),
                    _buildBranchItem("Bank 1656 Union Street", "30 m", textColor),
                    
                    const SizedBox(height: 20),
                  ],
                ),
              );
            },
          )
        ],
      ),
    );
  }

  // ویجت کمکی برای ساخت پین‌های فیک روی نقشه
  Widget _buildFakePin() {
    return const Icon(Icons.location_on, color: kPrimaryColor, size: 40);
  }

  Widget _buildBranchItem(String name, String distance, Color? textColor) {
    return Container(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: kPrimaryColor),
          const SizedBox(width: 15),
          Expanded(child: Text(name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: textColor))),
          Text(distance, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
        ],
      ),
    );
  }
}