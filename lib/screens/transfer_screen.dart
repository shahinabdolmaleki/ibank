import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../constants.dart';
import '../utils/app_strings.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import 'transfer_success_screen.dart'; // صفحه موفقیت تراکنش

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  int _selectedTransactionIndex = 0;
  bool _saveBeneficiary = false;

  // کنترلرها برای دریافت متن ورودی کاربر
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // دریافت متغیرهای زبان و تم
    final strings = AppStrings.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;
    final cardColor = Theme.of(context).cardColor;
    final scaffoldColor = Theme.of(context).scaffoldBackgroundColor;

    return Scaffold(
      backgroundColor: scaffoldColor,
      appBar: AppBar(
        title: Text(
          strings['transfer']!, 
          style: TextStyle(fontWeight: FontWeight.bold, color: textColor)
        ),
        centerTitle: false,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: textColor, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      // استفاده از BlocListener برای گوش دادن به نتیجه اثر انگشت
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is TransactionSuccess) {
            // اگر اثر انگشت تایید شد -> رفتن به صفحه موفقیت
            Navigator.push(
              context, 
              MaterialPageRoute(builder: (_) => TransferSuccessScreen(
                amount: "\$${_amountController.text.isEmpty ? '0' : _amountController.text}",
                name: _nameController.text.isEmpty ? 'Unknown' : _nameController.text,
              ))
            );
          } else if (state is AuthFailure) {
            // نمایش خطا در صورت عدم تایید
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- کارت مبدا ---
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: isDark ? Colors.white10 : Colors.grey.shade300),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "VISA **** **** **** 1234", 
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textColor)
                    ),
                    Icon(Icons.keyboard_arrow_down, color: textColor),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "${strings['available_balance']!} : 10,000\$", 
                style: const TextStyle(color: kPrimaryColor, fontWeight: FontWeight.bold, fontSize: 13)
              ),
              
              const SizedBox(height: 25),

              // --- نوع تراکنش ---
              Text(
                strings['choose_transaction']!, 
                style: TextStyle(color: Colors.grey, fontSize: 13, fontWeight: FontWeight.w500)
              ),
              const SizedBox(height: 15),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildTransactionItem(0, Icons.credit_card, strings['trans_card']!, isDark),
                    _buildTransactionItem(1, Icons.person, strings['trans_bank']!, isDark),
                    _buildTransactionItem(2, Icons.account_balance, strings['trans_other']!, isDark),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // --- انتخاب ذینفع ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    strings['choose_beneficiary']!, 
                    style: const TextStyle(color: Colors.grey, fontSize: 13, fontWeight: FontWeight.w500)
                  ),
                  Text(
                    strings['find_beneficiary']!, 
                    style: const TextStyle(color: kPrimaryColor, fontSize: 13, fontWeight: FontWeight.bold)
                  ),
                ],
              ),
              const SizedBox(height: 15),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    // دکمه افزودن
                    Container(
                      width: 60, height: 60,
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      decoration: BoxDecoration(
                        color: cardColor,
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                      ),
                      child: const Icon(Icons.add, color: Colors.grey),
                    ),
                    const SizedBox(width: 10),
                    // آواتارها
                    _buildBeneficiaryAvatar("Emma", "https://i.pravatar.cc/150?img=5", textColor),
                    _buildBeneficiaryAvatar("Justin", "https://i.pravatar.cc/150?img=3", textColor),
                    _buildBeneficiaryAvatar("Amanda", "https://i.pravatar.cc/150?img=9", textColor),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // --- فرم‌های ورودی ---
              _buildTextField(strings['name_hint']!, isDark, cardColor, textColor, controller: _nameController),
              const SizedBox(height: 15),
              _buildTextField(strings['card_num_hint']!, isDark, cardColor, textColor, isNumber: true),
              const SizedBox(height: 15),
              _buildTextField(strings['amount_hint']!, isDark, cardColor, textColor, isNumber: true, controller: _amountController),
              const SizedBox(height: 15),
              _buildTextField(strings['content_hint']!, isDark, cardColor, textColor),

              const SizedBox(height: 20),

              // --- چک‌باکس ---
              Row(
                children: [
                  Checkbox(
                    value: _saveBeneficiary,
                    activeColor: kPrimaryColor,
                    onChanged: (val) {
                      setState(() { _saveBeneficiary = val!; });
                    },
                  ),
                  Expanded(
                    child: Text(
                      strings['save_beneficiary']!, 
                      style: TextStyle(color: textColor, fontSize: 13)
                    )
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // --- دکمه تایید نهایی ---
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    // فراخوانی ایونت بیومتریک در BLoC
                    context.read<AuthBloc>().add(TransactionAuthRequested());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: Text(
                    strings['confirm']!, 
                    style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)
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

  // ویجت‌های کمکی برای تمیزی کد
  Widget _buildTransactionItem(int index, IconData icon, String title, bool isDark) {
    bool isSelected = _selectedTransactionIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() { _selectedTransactionIndex = index; });
      },
      child: Container(
        width: 110,
        height: 100,
        margin: const EdgeInsets.only(right: 15),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryColor : (isDark ? Colors.white10 : Colors.grey.shade100),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? Colors.white : Colors.grey, size: 28),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey,
                fontSize: 10,
                fontWeight: FontWeight.w500
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBeneficiaryAvatar(String name, String imageUrl, Color? textColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(imageUrl),
          ),
          const SizedBox(height: 5),
          Text(name, style: TextStyle(color: textColor, fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildTextField(String hint, bool isDark, Color cardColor, Color? textColor, {bool isNumber = false, TextEditingController? controller}) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black12 : Colors.grey.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        style: TextStyle(color: textColor),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    );
  }
}