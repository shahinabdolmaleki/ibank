import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../constants.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/custom_button.dart';
import 'change_password_screen.dart';

class OtpVerificationScreen extends StatelessWidget {
  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Forgot password", style: TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Type a code", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            
            // ورودی کد ۴ رقمی ساده
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(4, (index) => _buildDigitBox(context)),
            ),
            
            const SizedBox(height: 10),
            const Text("We texted you a code to verify your phone number (+84) 039...", style: TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 30),
            
            BlocConsumer<AuthBloc, AuthState>(
              listener: (context, state) {
                if (state is OtpVerifiedSuccess) {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: context.read<AuthBloc>(),
                      child: const ChangePasswordScreen(),
                    )
                  ));
                }
              },
              builder: (context, state) {
                 if (state is AuthLoading) return const Center(child: CircularProgressIndicator(color: kPrimaryColor));
                 return CustomButton(
                  text: "Verify",
                  onPressed: () {
                    context.read<AuthBloc>().add(VerifyOtpRequested("1234"));
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDigitBox(BuildContext context) {
    return Container(
      width: 60, height: 60,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: const Center(
        child: Text("5", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)), // عدد فیک برای نمایش
      ),
    );
  }
}