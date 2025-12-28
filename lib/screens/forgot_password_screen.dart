import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../constants.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';
import 'otp_verification_screen.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Forgot password", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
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
            const Text("Type your phone number", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            const CustomTextField(hintText: "(+84) ..."),
            const SizedBox(height: 10),
            const Text(
              "We texted you a code to verify your phone number",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 30),
            
            BlocConsumer<AuthBloc, AuthState>(
              listener: (context, state) {
                if (state is OtpSentSuccess) {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: context.read<AuthBloc>(),
                      child: const OtpVerificationScreen(),
                    )
                  ));
                }
              },
              builder: (context, state) {
                if (state is AuthLoading) return const Center(child: CircularProgressIndicator(color: kPrimaryColor));
                
                return CustomButton(
                  text: "Send",
                  onPressed: () {
                    context.read<AuthBloc>().add(ForgotPasswordRequested("0912..."));
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}