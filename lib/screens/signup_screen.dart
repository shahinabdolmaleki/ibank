import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../constants.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';
import 'home_screen.dart'; // برای رفتن به خانه بعد از ثبت نام موفق

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool isChecked = false;

  // 1. تعریف کنترلرها برای گرفتن متن ورودی
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SafeArea(
        bottom: false,
        child: Container(
          color: kBackgroundColor,
          height: size.height,
          child: Stack(
            children: [
              // پس‌زمینه بنفش بالا
              Container(height: size.height * 0.35, color: kPrimaryColor),
              
              // دکمه بازگشت و تایتل
              Positioned(
                top: 20, left: 20,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20)
                    ),
                    const SizedBox(width: 10),
                    const Text("Sign up", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              
              // کارت اصلی محتوا
              Positioned(
                top: 80, left: 0, right: 0, bottom: 0,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Welcome to us,", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: kPrimaryColor)),
                        const Text("Hello there, create New account", style: TextStyle(color: Colors.grey)),
                        const SizedBox(height: 20),
                        
                        // آیکون وسط
                        Center(
                          child: Container(
                            height: 100, width: 100,
                            decoration: BoxDecoration(color: Colors.purple.shade50, shape: BoxShape.circle),
                            child: const Icon(Icons.person_add_alt_1, size: 40, color: kPrimaryColor),
                          ),
                        ),
                        const SizedBox(height: 30),
                        
                        // 2. اتصال کنترلرها به فیلدها
                        CustomTextField(hintText: "Name", controller: _nameController),
                        const SizedBox(height: 15),
                        CustomTextField(hintText: "Email or Phone", controller: _emailController),
                        const SizedBox(height: 15),
                        CustomTextField(hintText: "Password", isPassword: true, controller: _passwordController),
                        
                        const SizedBox(height: 20),
                        
                        // چک‌باکس قوانین
                        Row(
                          children: [
                            Checkbox(
                              value: isChecked,
                              activeColor: kPrimaryColor,
                              onChanged: (val) => setState(() => isChecked = val!),
                            ),
                            const Expanded(
                              child: Text.rich(
                                TextSpan(
                                  text: "By creating an account you agree to our ",
                                  style: TextStyle(color: Colors.grey, fontSize: 12),
                                  children: [
                                    TextSpan(text: "Term and Conditions", style: TextStyle(color: kPrimaryColor, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // 3. دکمه ثبت نام با BlocConsumer
                        BlocConsumer<AuthBloc, AuthState>(
                          listener: (context, state) {
                            if (state is AuthSuccess) {
                              // موفقیت: رفتن به صفحه اصلی و حذف صفحات قبلی
                              Navigator.pushAndRemoveUntil(
                                context, 
                                MaterialPageRoute(builder: (_) => const HomeScreen()), 
                                (route) => false
                              );
                            } else if (state is AuthFailure) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(state.error), backgroundColor: Colors.red),
                              );
                            }
                          },
                          builder: (context, state) {
                            if (state is AuthLoading) {
                              return const Center(child: CircularProgressIndicator(color: kPrimaryColor));
                            }
                            
                            return CustomButton(
                              text: "Sign up",
                              // دکمه فقط وقتی فعال است که تیک زده شده باشد
                              onPressed: isChecked ? () {
                                 // ارسال داده‌های واقعی کنترلرها به BLoC
                                 context.read<AuthBloc>().add(SignUpRequested(
                                   _nameController.text, 
                                   _emailController.text, 
                                   _passwordController.text
                                 ));
                              } : null,
                              backgroundColor: isChecked ? kPrimaryColor : Colors.grey.shade300,
                            );
                          },
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // لینک ورود
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Have an account? ", style: TextStyle(color: Colors.grey)),
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: const Text("Sign In", style: TextStyle(color: kPrimaryColor, fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20), // فاصله انتهایی برای اسکرول بهتر
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}