import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../constants.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';
import 'home_screen.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Change password")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const CustomTextField(hintText: "New Password", isPassword: true),
            const SizedBox(height: 15),
            const CustomTextField(hintText: "Confirm Password", isPassword: true),
            const SizedBox(height: 30),
            
            BlocListener<AuthBloc, AuthState>(
              listener: (context, state) {
                if (state is PasswordChangedSuccess) {
                  _showSuccessDialog(context);
                }
              },
              child: CustomButton(
                text: "Change password",
                onPressed: () {
                  context.read<AuthBloc>().add(ChangePasswordRequested("newpass"));
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.network('https://cdn-icons-png.flaticon.com/512/190/190411.png', height: 100), // آیکون قفل/امنیت
            const SizedBox(height: 20),
            const Text("Change password successfully!", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: kPrimaryColor)),
            const SizedBox(height: 10),
            const Text("You have successfully change password.\nPlease use the new password when Sign in.", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 20),
            CustomButton(text: "Ok", onPressed: () {
              Navigator.of(ctx).pop(); // بستن دیالوگ
              // رفتن به خانه
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const HomeScreen()), (route) => false);
            })
          ],
        ),
      ),
    );
  }
}