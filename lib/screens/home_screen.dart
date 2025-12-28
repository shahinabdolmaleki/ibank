import 'package:flutter/material.dart';
import '../constants.dart';
import '../utils/app_strings.dart'; // برای ترجمه متن‌ها
import 'transfer_screen.dart'; // ایمپورت صفحه انتقال وجه

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // داده‌های کارت‌ها (رنگ و اطلاعات با نام جدید)
  final List<Map<String, dynamic>> cardsData = [
    {
      'color1': const Color(0xFF180F4A),
      'color2': const Color(0xFF2E2375),
      'name': 'Shahin Abdolmaleki', // نام تغییر یافته
      'number': '4756  ••••  ••••  9018',
      'balance': '\$3,469.52',
      'type': 'Amazon Platinium'
    },
    {
      'color1': const Color(0xFF004D40),
      'color2': const Color(0xFF00695C),
      'name': 'Shahin Abdolmaleki',
      'number': '1234  ••••  ••••  5678',
      'balance': '\$12,050.00',
      'type': 'Visa Gold'
    },
    {
      'color1': const Color(0xFFB71C1C),
      'color2': const Color(0xFFD32F2F),
      'name': 'Shahin Abdolmaleki',
      'number': '9876  ••••  ••••  4321',
      'balance': '\$540.20',
      'type': 'MasterCard'
    },
    {
      'color1': const Color(0xFF3E2723),
      'color2': const Color(0xFF5D4037),
      'name': 'Shahin Abdolmaleki',
      'number': '1122  ••••  ••••  3344',
      'balance': '\$1,200.00',
      'type': 'American Express'
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    
    // دریافت اطلاعات تم برای تنظیم رنگ‌ها
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = Theme.of(context).scaffoldBackgroundColor;
    final cardColor = Theme.of(context).cardColor;
    
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Stack(
        children: [
          // 1. لایه پس‌زمینه (بنفش بالا و رنگ تم پایین)
          Column(
            children: [
              Container(height: size.height * 0.35, color: kPrimaryColor),
              Expanded(child: Container(color: Colors.transparent)),
            ],
          ),

          // 2. لایه کانتینر اصلی با گوشه‌های گرد
          Positioned(
            top: size.height * 0.28,
            left: 0, right: 0, bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: cardColor, // رنگ سفید در لایت، تیره در دارک
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
              ),
            ),
          ),

          // 3. محتوای اصلی (اسکرول‌خور)
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  
                  // --- Header (پروفایل و خوش‌آمدگویی) ---
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: _buildHeader(context),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // --- کارت‌های پشته‌ای (Wallet Stack Effect) ---
                  SizedBox(
                    // ارتفاع داینامیک بر اساس تعداد کارت‌ها
                    height: 220.0 + (cardsData.length * 35.0), 
                    child: CardStackWidget(cardsData: cardsData),
                  ),
                  
                  const SizedBox(height: 10),

                  // --- منوی گرید (دکمه‌ها) ---
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: _buildGridMenu(context, isDark),
                  ),
                  
                  // فضای خالی انتهایی (برای اینکه زیر نوار پایین نرود)
                  const SizedBox(height: 100), 
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ویجت هدر با عکس از پوشه assets
  Widget _buildHeader(BuildContext context) {
    final strings = AppStrings.of(context);
    
    return Row(
      children: [
        const CircleAvatar(
          radius: 22, 
          // استفاده از عکس لوکال
          backgroundImage: AssetImage('assets/images/user_avatar.jpg'),
        ),
        const SizedBox(width: 12),
        Text(strings['welcome']!, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
        const Spacer(),
        Stack(
          children: [
            const Icon(Icons.notifications, color: Colors.white, size: 28),
            Positioned(
              right: 0, top: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                child: const Text("3", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            )
          ],
        )
      ],
    );
  }

  // ویجت منوی گرید
  Widget _buildGridMenu(BuildContext context, bool isDark) {
    final strings = AppStrings.of(context); // ترجمه

    // لیست دکمه‌ها (ID برای شناسایی کلیک است)
    final List<Map<String, dynamic>> menuItems = [
      {'id': 'account', 'icon': Icons.account_balance_wallet, 'title': strings['account'], 'color': Colors.indigo},
      {'id': 'transfer', 'icon': Icons.sync_alt, 'title': strings['transfer'], 'color': Colors.pink}, // دکمه انتقال
      {'id': 'withdraw', 'icon': Icons.atm, 'title': strings['withdraw'], 'color': Colors.blue},
      {'id': 'mobile', 'icon': Icons.phone_android, 'title': strings['mobile'], 'color': Colors.orange},
      {'id': 'bill', 'icon': Icons.receipt, 'title': strings['bill'], 'color': Colors.teal},
      {'id': 'save', 'icon': Icons.savings, 'title': strings['save'], 'color': Colors.deepPurple},
      {'id': 'credit_card', 'icon': Icons.credit_card, 'title': strings['credit_card'], 'color': Colors.redAccent},
      {'id': 'report', 'icon': Icons.analytics, 'title': strings['report'], 'color': Colors.indigoAccent},
      {'id': 'beneficiary', 'icon': Icons.contact_page, 'title': strings['beneficiary'], 'color': Colors.pinkAccent},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: menuItems.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, crossAxisSpacing: 15, mainAxisSpacing: 15, childAspectRatio: 0.9,
      ),
      itemBuilder: (context, index) {
        final item = menuItems[index];

        return GestureDetector(
          onTap: () {
            // --- منطق نویگیشن ---
            if (item['id'] == 'transfer') {
              // باز کردن صفحه انتقال وجه
              Navigator.push(context, MaterialPageRoute(builder: (_) => const TransferScreen()));
            } else {
              // نمایش پیام برای بقیه دکمه‌ها
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("${item['title']} Coming Soon"),
                  duration: const Duration(milliseconds: 800),
                )
              );
            }
          },
          child: Container(
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF2C2C2C) : Colors.white, // رنگ آیتم در دارک مود
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: isDark ? Colors.black26 : Colors.grey.withOpacity(0.08), 
                  blurRadius: 15, 
                  offset: const Offset(0, 5)
                )
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item['icon'], color: item['color'], size: 30),
                const SizedBox(height: 10),
                Text(
                  item['title'], 
                  textAlign: TextAlign.center, 
                  style: TextStyle(
                    fontSize: 11, 
                    color: isDark ? Colors.white70 : Colors.grey.shade600,
                    fontWeight: FontWeight.w500
                  )
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// =========================================================================
// ویجت جداگانه برای افکت STACK کارت‌ها (کیف پول)
// =========================================================================
class CardStackWidget extends StatefulWidget {
  final List<Map<String, dynamic>> cardsData;
  const CardStackWidget({super.key, required this.cardsData});
  @override
  State<CardStackWidget> createState() => _CardStackWidgetState();
}

class _CardStackWidgetState extends State<CardStackWidget> {
  late PageController _pageController;
  double _page = 0.0;
  final double cardHeight = 220.0;
  final double visibleOffset = 35.0; // مقدار بیرون‌زدگی کارت‌های پشتی

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 1.0);
    _pageController.addListener(() {
      setState(() { _page = _pageController.page!; });
    });
  }
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: _pageController,
      scrollDirection: Axis.vertical,
      physics: const BouncingScrollPhysics(),
      itemCount: widget.cardsData.length,
      itemBuilder: (context, index) {
        double position = index - _page;
        double scale = 1.0;
        double translationY = 0.0;
        double opacity = 1.0;

        if (position >= 0) {
          // کارت‌های پایین -> بالا کشیده می‌شوند تا زیر کارت فعلی بروند
          double offset = (cardHeight - visibleOffset);
          translationY = -position * offset;
          scale = 1.0 - (position * 0.05).clamp(0.0, 0.2);
        } else {
          // کارت‌های بالا -> با اسکرول بالا می‌روند
          translationY = 0; 
          scale = 1.0 + (position * 0.1);
          opacity = 1.0 + (position * 0.5).clamp(-1.0, 0.0);
        }

        return Transform(
          alignment: Alignment.topCenter,
          transform: Matrix4.identity()..translate(0.0, translationY)..scale(scale),
          child: Opacity(
            opacity: opacity.clamp(0.0, 1.0),
            child: Align(
              alignment: Alignment.topCenter,
              child: _buildSingleCard(widget.cardsData[index]),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSingleCard(Map<String, dynamic> data) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      height: cardHeight,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: LinearGradient(
          colors: [data['color1'], data['color2']],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, -5), // سایه رو به بالا
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -50, top: -50,
            child: Container(width: 200, height: 200, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.1))),
          ),
          Positioned(
            right: -20, top: -80,
            child: Container(width: 250, height: 250, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.05))),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(data['name'], style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500)),
                    const Icon(Icons.credit_card, color: Colors.white70),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(data['type'], style: const TextStyle(color: Colors.white70, fontSize: 12)),
                    const SizedBox(height: 10),
                    Text(
                      data['number'], 
                      style: const TextStyle(color: Colors.white, fontSize: 18, letterSpacing: 2, fontFamily: "Courier")
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(data['balance'], style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    const Text("VISA", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}