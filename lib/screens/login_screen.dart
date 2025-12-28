import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../constants.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';
import 'signup_screen.dart';
import 'forgot_password_screen.dart';
import 'main_screen.dart'; // هدایت به صفحه اصلی (تب‌ها)

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SingleChildScrollView(
        child: SizedBox(
          height: size.height,
          child: Stack(
            children: [
              // پس‌زمینه بنفش بالا
              Container(
                height: size.height * 0.4,
                decoration: const BoxDecoration(color: kPrimaryColor),
              ),
              // هدر صفحه
              Positioned(
                top: 50, left: 20, right: 20,
                child: Row(
                  children: [
                    const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                    const SizedBox(width: 10),
                    const Text("Sign in", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              // کارت سفید اصلی
              Positioned(
                top: 120, left: 0, right: 0, bottom: 0,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Welcome Back", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: kPrimaryColor)),
                      const Text("Hello there, sign in to continue", style: TextStyle(color: Colors.grey)),
                      const SizedBox(height: 20),
                      
                      Center(
                        child: Container(
                          height: 120, width: 120,
                          decoration: BoxDecoration(color: Colors.purple.shade50, shape: BoxShape.circle),
                          child: const Icon(Icons.lock_outline, size: 50, color: kPrimaryColor),
                        ),
                      ),
                      
                      const SizedBox(height: 30),
                      
                      const CustomTextField(hintText: "Username or Email"),
                      const SizedBox(height: 15),
                      const CustomTextField(hintText: "Password", isPassword: true),
                      
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (_) => 
                              BlocProvider.value(value: context.read<AuthBloc>(), child: const ForgotPasswordScreen())
                            ));
                          },
                          child: const Text("Forgot your password?", style: TextStyle(color: Colors.grey, fontSize: 12)),
                        ),
                      ),
                      
                      const SizedBox(height: 10),
                      
                      BlocConsumer<AuthBloc, AuthState>(
                        listener: (context, state) {
                          if (state is AuthSuccess) {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Login Successful!")));
                            Navigator.pushAndRemoveUntil(
                              context, 
                              MaterialPageRoute(builder: (_) => const MainScreen()), 
                              (route) => false
                            );
                          } else if (state is AuthFailure) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error), backgroundColor: Colors.red));
                          }
                        },
                        builder: (context, state) {
                          if (state is AuthLoading) {
                            return const Center(child: CircularProgressIndicator(color: kPrimaryColor));
                          }
                          return CustomButton(
                            text: "Sign in",
                            onPressed: () {
                              context.read<AuthBloc>().add(LoginRequested("test", "pass"));
                            },
                          );
                        },
                      ),
                      
                      const Spacer(),
                      
                      Center(
                        child: GestureDetector(
                          onTap: () {
                            // فراخوانی ایونت بیومتریک
                            context.read<AuthBloc>().add(BiometricLoginRequested());
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey.withOpacity(0.05), // هاله دور انگشت
                            ),
                            child: const Icon(Icons.fingerprint, size: 60, color: kSecondaryColor),
                          ),
                        ),
                      ),
                      
                      const Spacer(),
                      
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Don't have an account? ", style: TextStyle(color: Colors.grey)),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (_) => 
                                BlocProvider.value(value: context.read<AuthBloc>(), child: const SignUpScreen())
                              ));
                            },
                            child: const Text("Sign Up", style: TextStyle(color: kPrimaryColor, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}